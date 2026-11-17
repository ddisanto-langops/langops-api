import os
import jwt
import secrets
from fastapi import HTTPException, status, Request, Depends
from fastapi.security import APIKeyHeader

CF_TEAM_URL = os.getenv("CF_TEAM_URL")
TRUSTED_AUDIENCES = os.getenv("TRUSTED_AUDIENCES")
LOCAL_CLIENT_ID = os.getenv("CF_ACCESS_CLIENT_ID")
LOCAL_CLIENT_SECRET = os.getenv("CF_ACCESS_CLIENT_SECRET")

CLOUDFLARED_IP = os.getenv("CLOUDFLARED_IP")

CERTS_URL = f"{CF_TEAM_URL}/cdn-cgi/access/certs"

cf_jwt_header = APIKeyHeader(name="Cf-Access-Jwt-Assertion", auto_error=False)
cf_id_header = APIKeyHeader(name="CF-Access-Client-Id", auto_error=False)
cf_secret_header = APIKeyHeader(name="CF-Access-Client-Secret", auto_error=False)

jwks_client = jwt.PyJWKClient(CERTS_URL) if CF_TEAM_URL else None


def get_trusted_audiences(audiences: str) -> list[str]:
    """Compiles a list of trusted audience tokens, filtering out empty variables."""
    if not audiences:
        return []
    return [aud.strip() for aud in audiences.split(",") if aud]


def verify_local_credentials(request: Request, client_id: str, client_secret: str) -> dict:
    """Validates local service credentials using constant-time comparison."""
    # Prevent traffic from using service auth via Cloudflared tunnel
    if CLOUDFLARED_IP and request.client and request.client.host == CLOUDFLARED_IP:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Client ID/Secret auth is not permitted from the Cloudflare tunnel proxy",
        )

    if not LOCAL_CLIENT_ID or not LOCAL_CLIENT_SECRET:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail="Local client credentials are not configured on the server",
        )

    id_valid = secrets.compare_digest(client_id, LOCAL_CLIENT_ID)
    secret_valid = secrets.compare_digest(client_secret, LOCAL_CLIENT_SECRET)

    if not (id_valid and secret_valid):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid CF-Access-Client-Id or CF-Access-Client-Secret",
        )

    return {"sub": client_id, "auth_method": "local_client_secret"}


async def verify_jwt(
    request: Request,
    token: str = Depends(cf_jwt_header),
    client_id: str = Depends(cf_id_header),
    client_secret: str = Depends(cf_secret_header),
) -> dict:
    """
    Validates either a Cloudflare Access JWT (internet traffic) or
    CF-Access-Client-Id / CF-Access-Client-Secret headers (DEV or local LXC traffic).
    """
    accepted_environments = {"DEV", "PROD"}
    environment = os.getenv("ENVIRONMENT")
    if environment not in accepted_environments:
        raise ValueError("Auth error: user must specify either 'DEV' or 'PROD' environment.")

    # 1. DEV ENVIRONMENT
    if environment == "DEV":
        if not client_id or not client_secret:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Missing CF-Access-Client-Id or CF-Access-Client-Secret for DEV environment",
            )
        return {"sub": client_id, "auth_method": "dev"}

    # 2. PROD ENVIRONMENT: LOCAL CLIENT ID & SECRET
    if not token and client_id and client_secret:
        return verify_local_credentials(request, client_id, client_secret)

    # 3. PROD ENVIRONMENT: CLOUDFLARE JWT
    if not token:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Missing authentication: provide Cf-Access-Jwt-Assertion or Client ID/Secret headers",
        )

    try:
        audiences = get_trusted_audiences(TRUSTED_AUDIENCES)
        if not audiences:
            raise HTTPException(
                status.HTTP_500_INTERNAL_SERVER_ERROR,
                detail="Target audience missing or not in list of trusted audiences",
            )

        target_audience = audiences[0] if len(audiences) == 1 else audiences
        signing_key = jwks_client.get_signing_key_from_jwt(token)

        payload = jwt.decode(
            token,
            signing_key.key,
            algorithms=["RS256"],
            audience=target_audience,
            issuer=CF_TEAM_URL,
            options={"require": ["aud"]},
        )
        return payload

    except jwt.InvalidAudienceError:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid audience")
    except jwt.InvalidIssuerError:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid issuer")
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Token expired")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid token")
