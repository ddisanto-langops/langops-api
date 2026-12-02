BEGIN;

TRUNCATE TABLE langops_products, webhook_failures RESTART IDENTITY CASCADE;

-- No parent/child ordering is needed: the schema has no foreign keys.
--
-- Constraints applied to the generated data:
--   product_status         : archived | published | pending | deleted | unknown
--   trello_product_code    : one of the codes in productCodeEnum
--   media_groups           : derived from the per-code rules in productCodeEnum
--   trello_target_language : fr, de, es, pt, nl, it, af, fi, he
--   crowdin_project_id     : the <category><lang> project matching the row's language

-- ---------------------------------------------------------------------------
-- langops_products
-- ---------------------------------------------------------------------------
INSERT INTO langops_products (
    id, date_created, date_deleted, media_groups, product_status,
    trello_id, trello_url, trello_title, trello_localized_title, trello_product_code, trello_target_language, trello_due_date, trello_date_published, trello_date_last_activity, trello_date_archived, trello_editor_url, trello_article_url, trello_word_count,
    youtube_id, youtube_localized_title, youtube_url, youtube_duration_seconds,
    crowdin_file_id, crowdin_project_id, crowdin_translation_progress, crowdin_approval_progress, crowdin_url
) VALUES
-- 01: AD | published | es/religion -> media_groups ['audio_video']
(
    'c4b930c8-9da2-52a6-84e0-4e0a0331b0d6', '2026-05-22 09:59:24+00', NULL, ARRAY['audio_video'], 'published',
    'a043bae1603803a839c0cb52', 'https://trello.com/c/7UFF0lyt/101-daily-audio-devotional-patience', 'Daily Audio Devotional: Patience', 'Devocional de audio diario: la paciencia', 'AD', 'es', '2026-06-07 17:00:00+00', '2026-06-05 12:00:00+00', '2026-06-05 12:25:00+00', NULL, 'https://editor.example.com/cards/ad/es/101', NULL, 2814,
    'MEqx-23Yd1K', 'Devocional de audio diario: la paciencia', 'https://www.youtube.com/watch?v=MEqx-23Yd1K', 540,
    48201, 680078, 100.0, 100.0, 'https://crowdin.com/editor/religiones/48201/en-es'
),
-- 02: ANN | published | fr/news -> media_groups ['interpretation']
(
    '29b444b6-d22a-5d72-ad2b-15f8b4e24f5a', '2026-04-24 17:25:23+00', NULL, ARRAY['interpretation'], 'published',
    '5aba1a8374eb35c0dc61e9b3', 'https://trello.com/c/e2nIIuhu/102-announcement-annual-conference-dates', 'Announcement: Annual Conference Dates', 'Annonce : dates de la conférence annuelle', 'ANN', 'fr', '2026-05-15 17:00:00+00', '2026-05-14 13:00:00+00', '2026-05-14 13:33:00+00', NULL, 'https://editor.example.com/cards/ann/fr/102', NULL, 822,
    NULL, NULL, NULL, NULL,
    48202, 680084, 100.0, 100.0, 'https://crowdin.com/editor/newsfr/48202/en-fr'
),
-- 03: BCC | pending | de/religion -> media_groups ['literature']
(
    'c9936b8d-32b8-5479-bd64-c25585cb4fbf', '2026-09-25 16:49:59+00', NULL, ARRAY['literature'], 'pending',
    'cd22a969748fa1ecc5420bbf', 'https://trello.com/c/vfGm0fMX/103-bible-correspondence-course-lesson-4', 'Bible Correspondence Course, Lesson 4', 'Bibel-Fernkurs, Lektion 4', 'BCC', 'de', '2026-12-08 17:00:00+00', NULL, '2026-11-27 07:00:00+00', NULL, 'https://editor.example.com/cards/bcc/de/103', NULL, 2451,
    NULL, NULL, NULL, NULL,
    48203, 680092, 9.6, 5.4, 'https://crowdin.com/editor/religionde/48203/en-de'
),
-- 04: BS | published | nl/religion -> media_groups ['interpretation']
(
    '7dd119ca-af01-5f8d-815b-7ee4f1178c0d', '2026-01-23 18:03:14+00', NULL, ARRAY['interpretation'], 'published',
    'ed40ef171cc2784d638b34fa', 'https://trello.com/c/bgHNUkON/104-bible-study-session-book-of-ruth', 'Bible Study Session: Book of Ruth', 'Bijbelstudie: het boek Rut', 'BS', 'nl', '2026-02-08 17:00:00+00', '2026-02-08 15:00:00+00', '2026-02-08 15:06:00+00', NULL, 'https://editor.example.com/cards/bs/nl/104', NULL, 2555,
    NULL, NULL, NULL, NULL,
    48204, 693545, 100.0, 100.0, 'https://crowdin.com/editor/religionnl/48204/en-nl'
),
-- 05: CWL | published | it/religion -> media_groups ['literature']
(
    '99f97bf6-ef5c-5d76-9679-6fa3bdd0a52e', '2026-05-23 08:05:59+00', NULL, ARRAY['literature'], 'published',
    '3a32e97cc31667baf165d337', 'https://trello.com/c/aRP5b1iD/105-booklet-understanding-prophecy-chapter-3', 'Booklet: Understanding Prophecy, Chapter 3', 'Opuscolo: comprendere la profezia, capitolo 3', 'CWL', 'it', '2026-06-13 17:00:00+00', '2026-06-12 14:00:00+00', '2026-06-12 14:33:00+00', NULL, 'https://editor.example.com/cards/cwl/it/105', NULL, 2421,
    NULL, NULL, NULL, NULL,
    48205, 693541, 100.0, 100.0, 'https://crowdin.com/editor/religionit/48205/en-it'
),
-- 06: KOD | published | pt/news -> media_groups ['audio_video', 'website']
(
    '52e98e65-9152-52f9-a4be-41852baa62cd', '2026-03-09 17:38:02+00', NULL, ARRAY['audio_video','website'], 'published',
    '3606f4c76ff8b24f98b098d2', 'https://trello.com/c/7ELkpOH3/106-key-insights-on-global-politics', 'Key Insights on Global Politics', 'Principais análises sobre a política global', 'KOD', 'pt', '2026-03-25 17:00:00+00', '2026-03-22 12:00:00+00', '2026-03-22 12:39:00+00', NULL, 'https://editor.example.com/cards/kod/pt/106', 'https://www.example.com/pt/key-insights-on-global-politics', 2765,
    'h7NtPZqTUwE', 'Principais análises sobre a política global', 'https://www.youtube.com/watch?v=h7NtPZqTUwE', 1260,
    48206, 693535, 100.0, 100.0, 'https://crowdin.com/editor/newspt/48206/en-pt'
),
-- 07: KOD | pending | af/news -> media_groups ['audio_video']
(
    '89e46d20-d822-560c-b948-aaf2a3fafe5b', '2026-11-11 08:05:40+00', NULL, ARRAY['audio_video'], 'pending',
    '7ff134eee52db9fa0d4af211', 'https://trello.com/c/iQlsMnQe/107-weekly-prophecy-update', 'Weekly Prophecy Update', 'Weeklikse profesie-opdatering', 'KOD', 'af', '2027-01-31 17:00:00+00', NULL, '2026-11-29 12:00:00+00', NULL, 'https://editor.example.com/cards/kod/af/107', NULL, 464,
    'VI_KctjH8sJ', 'Weeklikse profesie-opdatering', 'https://www.youtube.com/watch?v=VI_KctjH8sJ', 1180,
    48207, 693525, 11.0, 2.4, 'https://crowdin.com/editor/newsaf/48207/en-af'
),
-- 08: LIT | published | fi/archaeology -> media_groups ['literature']
(
    '45941858-0228-5c7c-a95c-4186a940dd36', '2026-05-05 11:12:52+00', NULL, ARRAY['literature'], 'published',
    '8605ef05aa58dfbe32c262ec', 'https://trello.com/c/ZptPJrXC/108-digging-into-the-past-a-field-guide', 'Digging Into the Past: A Field Guide', 'Menneisyyden kaivaminen: maastokäsikirja', 'LIT', 'fi', '2026-06-02 17:00:00+00', '2026-05-31 15:00:00+00', '2026-05-31 15:16:00+00', NULL, 'https://editor.example.com/cards/lit/fi/108', NULL, 1363,
    NULL, NULL, NULL, NULL,
    48208, 693497, 100.0, 100.0, 'https://crowdin.com/editor/archaeologyfi/48208/en-fi'
),
-- 09: LIT-S | published | he/archaeology -> media_groups ['website']
(
    '4969061f-76ec-5653-838f-98d20d8a8e6c', '2026-04-08 14:04:42+00', NULL, ARRAY['website'], 'published',
    '035df4a6f8f1f2f416b59869', 'https://trello.com/c/PrA5hsup/109-short-reader-the-dead-sea-scrolls', 'Short Reader: The Dead Sea Scrolls', 'מקראה קצרה: מגילות ים המלח', 'LIT-S', 'he', '2026-05-02 17:00:00+00', '2026-04-30 12:00:00+00', '2026-04-30 12:09:00+00', NULL, 'https://editor.example.com/cards/lit-s/he/109', 'https://www.example.com/he/short-reader-the-dead-sea-scrolls', 3398,
    NULL, NULL, NULL, NULL,
    48209, 693501, 100.0, 100.0, 'https://crowdin.com/editor/archaeologyhe/48209/en-he'
),
-- 10: LSS | published | es/youth -> media_groups ['magazines']
(
    '69600948-84ac-559c-b83c-27817c5beff5', '2026-03-25 11:51:12+00', NULL, ARRAY['magazines'], 'published',
    'e8a5b83a6b296d43c957a8cf', 'https://trello.com/c/toRpmF7O/110-youth-magazine-feature-finding-courage', 'Youth Magazine Feature: Finding Courage', 'Reportaje de la revista juvenil: encontrar valentía', 'LSS', 'es', '2026-04-12 17:00:00+00', '2026-04-12 17:00:00+00', '2026-04-12 17:17:00+00', NULL, 'https://editor.example.com/cards/lss/es/110', NULL, 2396,
    NULL, NULL, NULL, NULL,
    48210, 680096, 100.0, 100.0, 'https://crowdin.com/editor/youthes/48210/en-es'
),
-- 11: LSS | pending | fr/youth -> media_groups ['website']
(
    'ac0f278e-a610-55de-beda-6fdb84442bf5', '2026-10-13 10:47:55+00', NULL, ARRAY['website'], 'pending',
    '9c7e9b662bedec3cb78e1278', 'https://trello.com/c/iTuby3a4/111-youth-feature-making-good-friends', 'Youth Feature: Making Good Friends', 'Dossier jeunesse : se faire de bons amis', 'LSS', 'fr', '2027-02-06 17:00:00+00', NULL, '2026-11-28 08:00:00+00', NULL, 'https://editor.example.com/cards/lss/fr/111', NULL, 1462,
    NULL, NULL, NULL, NULL,
    48211, 693509, 78.5, 13.1, 'https://crowdin.com/editor/youthfr/48211/en-fr'
),
-- 12: LT | published | de/news -> media_groups ['audio_video', 'website']
(
    '2263a077-c7aa-5439-876f-480c0a15d841', '2026-07-28 17:57:14+00', NULL, ARRAY['audio_video','website'], 'published',
    'c737b35e126236570d6cf0e9', 'https://trello.com/c/d6SY3zht/112-live-talk-the-rise-of-new-alliances', 'Live Talk: The Rise of New Alliances', 'Live-Vortrag: der Aufstieg neuer Allianzen', 'LT', 'de', '2026-08-26 17:00:00+00', '2026-08-25 15:00:00+00', '2026-08-25 15:29:00+00', NULL, 'https://editor.example.com/cards/lt/de/112', 'https://www.example.com/de/live-talk-the-rise-of-new-alliances', 2439,
    'BVrZKdInBZk', 'Live-Vortrag: der Aufstieg neuer Allianzen', 'https://www.youtube.com/watch?v=BVrZKdInBZk', 2410,
    48212, 680090, 100.0, 100.0, 'https://crowdin.com/editor/newsde/48212/en-de'
),
-- 13: MB | published | nl/news -> media_groups ['website']
(
    'aa0620b2-9abd-5f51-9485-0d8029f7d74e', '2026-02-16 17:38:47+00', NULL, ARRAY['website'], 'published',
    '0a270635c6cd4108f5acacf3', 'https://trello.com/c/BJHpiNrv/113-community-bulletin-december-edition', 'Community Bulletin: December Edition', 'Gemeenschapsbulletin: decemberuitgave', 'MB', 'nl', '2026-03-05 17:00:00+00', '2026-03-04 15:00:00+00', '2026-03-04 15:08:00+00', NULL, 'https://editor.example.com/cards/mb/nl/113', 'https://www.example.com/nl/community-bulletin-december-edition', 2820,
    NULL, NULL, NULL, NULL,
    48213, 693529, 100.0, 100.0, 'https://crowdin.com/editor/newsnl/48213/en-nl'
),
-- 14: OTHER | published | it/archaeology -> media_groups ['audio_video']
(
    'c062539a-6e70-5099-8062-2ea4aa4f081d', '2026-07-30 16:49:30+00', NULL, ARRAY['audio_video'], 'published',
    '04af6b1ba1cd91fc56585dd1', 'https://trello.com/c/7nzrbt7Q/114-interview-with-a-field-archaeologist', 'Interview with a Field Archaeologist', 'Intervista a un archeologo sul campo', 'OTHER', 'it', '2026-08-27 17:00:00+00', '2026-08-24 12:00:00+00', '2026-08-24 12:39:00+00', NULL, 'https://editor.example.com/cards/other/it/114', NULL, 1549,
    'UP7RcwkqVfU', 'Intervista a un archeologo sul campo', 'https://www.youtube.com/watch?v=UP7RcwkqVfU', 1320,
    48214, 693489, 100.0, 100.0, 'https://crowdin.com/editor/archaeologyit/48214/en-it'
),
-- 15: OTHER | pending | pt/religion -> media_groups ['emails']
(
    '4564713b-b397-515c-9c7f-5e0a13d612d4', '2026-11-01 16:48:44+00', NULL, ARRAY['emails'], 'pending',
    '75449e88336837b70463a585', 'https://trello.com/c/9iVcTOsT/115-reader-newsletter-questions-and-answers', 'Reader Newsletter: Questions and Answers', 'Boletim do leitor: perguntas e respostas', 'OTHER', 'pt', '2026-12-31 17:00:00+00', NULL, '2026-11-30 09:00:00+00', NULL, 'https://editor.example.com/cards/other/pt/115', NULL, 2433,
    NULL, NULL, NULL, NULL,
    48215, 693551, 31.2, 11.0, 'https://crowdin.com/editor/religionpt/48215/en-pt'
),
-- 16: PCD | archived | de/archaeology -> media_groups ['other']
(
    'ca0ee699-052b-58c6-af8c-f4e53b7b410f', '2025-10-16 09:35:48+00', NULL, ARRAY['other'], 'archived',
    'c9fd454b2004fac10475f4d1', 'https://trello.com/c/EejqJy6F/116-printable-study-chart-timeline-of-kings', 'Printable Study Chart: Timeline of Kings', 'Druckbare Lerntafel: Zeitleiste der Könige', 'PCD', 'de', '2025-11-12 17:00:00+00', '2025-11-11 13:00:00+00', '2026-02-03 13:00:00+00', '2026-02-03 13:00:00+00', 'https://editor.example.com/cards/pcd/de/116', NULL, 2295,
    NULL, NULL, NULL, NULL,
    48216, 680094, 100.0, 100.0, 'https://crowdin.com/editor/archaeologyde/48216/en-de'
),
-- 17: PN | published | fr/news -> media_groups ['emails']
(
    '153e9f1a-a0bc-53cc-ab78-eae03c65fff5', '2026-03-14 10:04:03+00', NULL, ARRAY['emails'], 'published',
    'e49690f1ca413826b7044d13', 'https://trello.com/c/QxkxMHNJ/117-prophecy-newsletter-december-issue', 'Prophecy Newsletter: December Issue', 'Lettre prophétique : numéro de décembre', 'PN', 'fr', '2026-04-02 17:00:00+00', '2026-03-31 13:00:00+00', '2026-03-31 13:38:00+00', NULL, 'https://editor.example.com/cards/pn/fr/117', NULL, 1632,
    NULL, NULL, NULL, NULL,
    48217, 680084, 100.0, 100.0, 'https://crowdin.com/editor/newsfr/48217/en-fr'
),
-- 18: POD | published | es/news -> media_groups ['audio_video', 'website']
(
    'acbe3049-244a-5b43-b281-f5e07efd7752', '2026-01-31 10:21:26+00', NULL, ARRAY['audio_video','website'], 'published',
    '77464879eb903ad90cd9c287', 'https://trello.com/c/R9by8dZT/118-podcast-understanding-the-middle-east', 'Podcast: Understanding the Middle East', 'Pódcast: comprender Oriente Medio', 'POD', 'es', '2026-03-01 17:00:00+00', '2026-02-27 12:00:00+00', '2026-02-27 12:27:00+00', NULL, 'https://editor.example.com/cards/pod/es/118', 'https://www.example.com/es/podcast-understanding-the-middle-east', 2703,
    'CFQHx30A3dD', 'Pódcast: comprender Oriente Medio', 'https://www.youtube.com/watch?v=CFQHx30A3dD', 2700,
    48218, 680076, 100.0, 100.0, 'https://crowdin.com/editor/newses/48218/en-es'
),
-- 19: POD | pending | he/news -> media_groups ['audio_video']
(
    'fb6e3d5f-92c0-54aa-949d-ad5bd0888f34', '2026-10-23 16:47:56+00', NULL, ARRAY['audio_video'], 'pending',
    '89770424e70acb4063d1fa2e', 'https://trello.com/c/SrZddcIL/119-podcast-economic-trends-ahead', 'Podcast: Economic Trends Ahead', 'פודקאסט: מגמות כלכליות לעתיד', 'POD', 'he', '2026-12-25 17:00:00+00', NULL, '2026-12-01 08:00:00+00', NULL, 'https://editor.example.com/cards/pod/he/119', NULL, 2149,
    'VyRAu1lq3ce', 'פודקאסט: מגמות כלכליות לעתיד', 'https://www.youtube.com/watch?v=VyRAu1lq3ce', 2460,
    48219, 693537, 35.9, 16.4, 'https://crowdin.com/editor/newshe/48219/en-he'
),
-- 20: PT | published | de/news -> media_groups ['magazines']
(
    '3f462f23-c154-5b9e-ac4b-d6c84bc8d91f', '2026-04-16 18:05:54+00', NULL, ARRAY['magazines'], 'published',
    '6edf36d657e6fca2f2f51d1e', 'https://trello.com/c/AI18EwQm/120-cover-story-a-continent-in-transition', 'Cover Story: A Continent in Transition', 'Titelgeschichte: ein Kontinent im Wandel', 'PT', 'de', '2026-05-10 17:00:00+00', '2026-05-07 15:00:00+00', '2026-05-07 15:33:00+00', NULL, 'https://editor.example.com/cards/pt/de/120', NULL, 2666,
    NULL, NULL, NULL, NULL,
    48220, 680090, 100.0, 100.0, 'https://crowdin.com/editor/newsde/48220/en-de'
),
-- 21: PT | published | nl/news -> media_groups ['website']
(
    'f681161a-9d24-5e55-af1b-fdf336fa88fe', '2026-07-29 15:57:18+00', NULL, ARRAY['website'], 'published',
    '01aefb61ad7be0c45289c21d', 'https://trello.com/c/mO4IcPPA/121-feature-article-the-future-of-energy', 'Feature Article: The Future of Energy', 'Hoofdartikel: de toekomst van energie', 'PT', 'nl', '2026-08-17 17:00:00+00', '2026-08-17 14:00:00+00', '2026-08-17 14:24:00+00', NULL, 'https://editor.example.com/cards/pt/nl/121', 'https://www.example.com/nl/feature-article-the-future-of-energy', 2856,
    NULL, NULL, NULL, NULL,
    48221, 693529, 100.0, 100.0, 'https://crowdin.com/editor/newsnl/48221/en-nl'
),
-- 22: PTVID | published | it/news -> media_groups ['audio_video', 'website']
(
    '7059573a-8b7e-5fd0-9eb6-487426720d5c', '2026-02-09 18:06:57+00', NULL, ARRAY['audio_video','website'], 'published',
    '4fb74fd1654b0d60dcfebdec', 'https://trello.com/c/OxNLPuvq/122-video-feature-trade-routes-through-history', 'Video Feature: Trade Routes Through History', 'Servizio video: le rotte commerciali nella storia', 'PTVID', 'it', '2026-02-24 17:00:00+00', '2026-02-22 14:00:00+00', '2026-02-22 14:04:00+00', NULL, 'https://editor.example.com/cards/ptvid/it/122', 'https://www.example.com/it/video-feature-trade-routes-through-history', 2823,
    'XI6UaMy4XgR', 'Servizio video: le rotte commerciali nella storia', 'https://www.youtube.com/watch?v=XI6UaMy4XgR', 840,
    48222, 693527, 100.0, 100.0, 'https://crowdin.com/editor/newsit/48222/en-it'
),
-- 23: PTVID | pending | af/news -> media_groups ['audio_video']
(
    '8f139c43-3395-5b30-8358-87518d30ea80', '2026-10-26 09:40:52+00', NULL, ARRAY['audio_video'], 'pending',
    '2eff4dc71c3aa6d816415b46', 'https://trello.com/c/nXpdm6Ul/123-video-feature-climate-and-food', 'Video Feature: Climate and Food', 'Videoberig: klimaat en voedsel', 'PTVID', 'af', '2027-02-05 17:00:00+00', NULL, '2026-11-26 08:00:00+00', NULL, 'https://editor.example.com/cards/ptvid/af/123', NULL, 3109,
    'aI8TfG4Idqv', 'Videoberig: klimaat en voedsel', 'https://www.youtube.com/watch?v=aI8TfG4Idqv', 905,
    48223, 693525, 87.5, 22.0, 'https://crowdin.com/editor/newsaf/48223/en-af'
),
-- 24: RV | published | fi/religion -> media_groups ['magazines']
(
    'f43cf912-3bfc-5238-bb35-e584a16dbb7d', '2026-02-27 17:13:52+00', NULL, ARRAY['magazines'], 'published',
    'b26176f057fd1a8f5631d7aa', 'https://trello.com/c/lBwPHjEv/124-review-faith-in-a-digital-age', 'Review: Faith in a Digital Age', 'Katsaus: usko digitaalisella aikakaudella', 'RV', 'fi', '2026-03-20 17:00:00+00', '2026-03-18 16:00:00+00', '2026-03-18 16:40:00+00', NULL, 'https://editor.example.com/cards/rv/fi/124', NULL, 461,
    NULL, NULL, NULL, NULL,
    48224, 693549, 100.0, 100.0, 'https://crowdin.com/editor/religionfi/48224/en-fi'
),
-- 25: RV | unknown | es/religion -> media_groups ['website']
(
    'a0ff2082-a648-5ddc-9307-e6e3ca8f95f1', '2026-11-10 15:22:41+00', NULL, ARRAY['website'], 'unknown',
    '4ff8c1d25c9042611759739b', 'https://trello.com/c/4oSnB90a/125-review-lessons-from-the-prophets', 'Review: Lessons from the Prophets', NULL, 'RV', 'es', NULL, NULL, '2026-11-10 15:22:41+00', NULL, NULL, NULL, NULL,
    NULL, NULL, NULL, NULL,
    NULL, NULL, NULL, NULL, NULL
),
-- 26: SER | published | pt/religion -> media_groups ['interpretation']
(
    'c97bf57d-0057-55e6-955b-ad57504b18e7', '2026-05-06 09:05:53+00', NULL, ARRAY['interpretation'], 'published',
    '1b7e52299b69486c1ae8d6e6', 'https://trello.com/c/zYtTTP7q/126-sermon-walking-by-faith', 'Sermon: Walking by Faith', 'Sermão: andar pela fé', 'SER', 'pt', '2026-05-22 17:00:00+00', '2026-05-22 14:00:00+00', '2026-05-22 14:08:00+00', NULL, 'https://editor.example.com/cards/ser/pt/126', NULL, 1976,
    NULL, NULL, NULL, NULL,
    48225, 693551, 100.0, 100.0, 'https://crowdin.com/editor/religionpt/48225/en-pt'
),
-- 27: SMT | archived | fr/religion -> media_groups ['interpretation']
(
    '39ce592d-87b3-5445-b6b3-ba249bd73c6d', '2025-10-18 08:11:17+00', NULL, ARRAY['interpretation'], 'archived',
    'c898515acdbf9593a31d5c9c', 'https://trello.com/c/08ymnB5z/127-sermonette-gratitude-in-hard-times', 'Sermonette: Gratitude in Hard Times', 'Sermonnette : la gratitude dans les épreuves', 'SMT', 'fr', '2025-11-10 17:00:00+00', '2025-11-08 15:00:00+00', '2026-01-07 15:00:00+00', '2026-01-07 15:00:00+00', 'https://editor.example.com/cards/smt/fr/127', NULL, 1193,
    NULL, NULL, NULL, NULL,
    48226, 680086, 100.0, 100.0, 'https://crowdin.com/editor/religionfr/48226/en-fr'
),
-- 28: TB | published | de/youth -> media_groups ['website']
(
    '5fd737ee-02a0-5c60-bb03-b145edb36ee8', '2026-04-16 17:03:00+00', NULL, ARRAY['website'], 'published',
    'd962a0b3655bc91029a4a774', 'https://trello.com/c/uHaRqepC/128-teen-blog-handling-peer-pressure', 'Teen Blog: Handling Peer Pressure', 'Teenager-Blog: mit Gruppendruck umgehen', 'TB', 'de', '2026-05-06 17:00:00+00', '2026-05-04 16:00:00+00', '2026-05-04 16:10:00+00', NULL, 'https://editor.example.com/cards/tb/de/128', 'https://www.example.com/de/teen-blog-handling-peer-pressure', 1496,
    NULL, NULL, NULL, NULL,
    48227, 693565, 100.0, 100.0, 'https://crowdin.com/editor/youthde/48227/en-de'
),
-- 29: TE | published | af/youth -> media_groups ['website']
(
    '0dd2b1d8-5f85-5cff-8d0b-530adc32a4b6', '2026-08-15 12:47:21+00', NULL, ARRAY['website'], 'published',
    '41762838a56b671566a46f2f', 'https://trello.com/c/cqWbGbYE/129-teen-essay-why-honesty-matters', 'Teen Essay: Why Honesty Matters', 'Tiener-opstel: hoekom eerlikheid saak maak', 'TE', 'af', '2026-09-05 17:00:00+00', '2026-09-03 16:00:00+00', '2026-09-03 16:06:00+00', NULL, 'https://editor.example.com/cards/te/af/129', 'https://www.example.com/af/teen-essay-why-honesty-matters', 2540,
    NULL, NULL, NULL, NULL,
    48228, 693505, 100.0, 100.0, 'https://crowdin.com/editor/youthaf/48228/en-af'
),
-- 30: TW | published | nl/youth -> media_groups ['audio_video', 'website']
(
    'a675b923-64b7-562f-b475-6822803beed0', '2026-01-23 12:29:28+00', NULL, ARRAY['audio_video','website'], 'published',
    'a83c5fa21422c1fa799aeaf5', 'https://trello.com/c/8TbdnxkV/130-teen-weekly-video-study-habits', 'Teen Weekly Video: Study Habits', 'Wekelijkse tienervideo: studiegewoonten', 'TW', 'nl', '2026-02-07 17:00:00+00', '2026-02-07 15:00:00+00', '2026-02-07 15:20:00+00', NULL, 'https://editor.example.com/cards/tw/nl/130', 'https://www.example.com/nl/teen-weekly-video-study-habits', 764,
    'p_FmYl9vC6k', 'Wekelijkse tienervideo: studiegewoonten', 'https://www.youtube.com/watch?v=p_FmYl9vC6k', 610,
    48229, 693513, 100.0, 100.0, 'https://crowdin.com/editor/youthnl/48229/en-nl'
),
-- 31: TW | pending | it/youth -> media_groups ['audio_video']
(
    '1158645b-7db6-53a1-8634-b595fdc56b6a', '2026-10-27 10:58:22+00', NULL, ARRAY['audio_video'], 'pending',
    '398f7cdf1a0bf895e6ca0a55', 'https://trello.com/c/iXP07lJF/131-teen-weekly-video-handling-stress', 'Teen Weekly Video: Handling Stress', 'Video settimanale per ragazzi: gestire lo stress', 'TW', 'it', '2027-01-16 17:00:00+00', NULL, '2026-11-26 06:00:00+00', NULL, 'https://editor.example.com/cards/tw/it/131', NULL, 978,
    'm8TYy0q1vrh', 'Video settimanale per ragazzi: gestire lo stress', 'https://www.youtube.com/watch?v=m8TYy0q1vrh', 655,
    48230, 693511, 62.3, 15.8, 'https://crowdin.com/editor/youthit/48230/en-it'
),
-- 32: LIT | deleted | fi/archaeology -> media_groups ['literature']
(
    '3b539069-3f75-5224-9c9f-8c41f095e0a2', '2026-05-08 11:19:51+00', '2026-06-07 11:19:51+00', ARRAY['literature'], 'deleted',
    '5523f7321d1cde05c262dcc2', 'https://trello.com/c/bZpObRub/132-digging-into-the-past-a-field-guide-duplicate', 'Digging Into the Past: A Field Guide (duplicate)', NULL, 'LIT', 'fi', NULL, NULL, '2026-06-07 11:19:51+00', NULL, NULL, NULL, 2371,
    NULL, NULL, NULL, NULL,
    NULL, NULL, NULL, NULL, NULL
);

-- ---------------------------------------------------------------------------
-- webhook_failures
-- ---------------------------------------------------------------------------
INSERT INTO webhook_failures (id, date_created, status_code, data) VALUES
('f1db82d3-1e4a-5e9d-9dd9-eab03031ee3b', '2026-11-23 13:43:36+00', '500',
     '{"source": "trello", "action": "updateCard", "card_id": "c737b35e126236570d6cf0e9", "error": "Internal Server Error", "retry_count": 3, "payload": {"listBefore": "In Translation", "listAfter": "Published"}}'::jsonb),
('ab5144c1-976f-5c43-a698-3e3be94e23b1', '2026-11-27 15:49:18+00', '502',
     '{"source": "trello", "action": "updateCard", "card_id": "c737b35e126236570d6cf0e9", "error": "Bad Gateway", "retry_count": 4, "payload": {"listBefore": "In Translation", "listAfter": "Published"}}'::jsonb),
('7547b8e9-3fb2-5ea6-9543-2627e75a66eb', '2026-11-26 16:33:26+00', '422',
     '{"source": "crowdin", "event": "file.translated", "file_id": 48223, "project_id": 693525, "error": "Unprocessable Entity: no matching product for file", "retry_count": 0}'::jsonb),
('a13c5f1e-f64b-51a4-9099-34bbe38e0976', '2026-11-22 11:51:38+00', '504',
     '{"source": "youtube", "event": "video.updated", "video_id": "BVrZKdInBZk", "error": "Gateway Timeout", "retry_count": 2, "duration_ms": 30004}'::jsonb),
('a5668fbc-d9c1-56dd-896f-77ab309f8c30', '2026-11-22 12:03:41+00', '401',
     '{"source": "trello", "action": "commentCard", "card_id": "01aefb61ad7be0c45289c21d", "error": "Unauthorized: invalid or expired token", "retry_count": 1}'::jsonb),
('fe1523b7-b1ff-5e7b-be73-c036461edef5', '2026-11-27 13:35:59+00', '429',
     '{"source": "crowdin", "event": "file.approved", "file_id": 48230, "project_id": 693511, "error": "Too Many Requests", "retry_after_seconds": 60, "retry_count": 5}'::jsonb),
('2c5408d1-d3ad-5b2f-9051-fa6220c8e506', '2026-11-21 16:54:07+00', '503',
     '{"source": "crowdin", "event": "file.created", "file_id": 48207, "project_id": 693525, "error": "Service Unavailable", "retry_count": 3}'::jsonb),
('1abe0849-070d-5dc8-8666-e208c8e4fb82', NULL, NULL,
     '{"source": "unknown", "error": "Malformed JSON body received by gateway", "raw_length": 0}'::jsonb);

-- ---------------------------------------------------------------------------
-- Sequence sync
-- ---------------------------------------------------------------------------
-- Intentionally omitted: both tables use UUID primary keys with
-- gen_random_uuid() defaults. There are no SERIAL/IDENTITY columns, so there
-- are no sequences to advance, and MAX(id) is not defined for UUID anyway.

COMMIT;