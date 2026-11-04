

USE youtube;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE post_comment;
TRUNCATE TABLE video_comment;
TRUNCATE TABLE subscribed;
TRUNCATE TABLE posts;
TRUNCATE TABLE videos;
TRUNCATE TABLE channels;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;


INSERT INTO `users` (user_id, username, role, created_at) VALUES
(1, 'Alice',   'admin',     '2025-09-01 09:00:00'),
(2, 'Bob',     'moderator', '2025-09-03 14:20:00'),
(3, 'Candice', 'moderator', '2025-09-10 11:05:00'),
(4, 'David',   'member',    '2025-10-02 18:45:00'),
(5, 'Emma',    'member',    '2025-10-15 08:30:00'),
(6, 'Frank',   'member',    '2025-11-01 20:10:00'),
(7, 'Grace',   'member',    '2025-11-20 16:00:00'),
(8, 'Hiro',    'member',    '2025-12-05 12:15:00');


INSERT INTO `channels` (channel_id, user_id, channel_name, description) VALUES
(1, 1, 'Site News',      'Official announcements and updates.'),
(2, 2, 'Bob Builds',     'Woodworking projects for beginners.'),
(3, 3, 'Candice Codes',  'Short programming tutorials in Python and SQL.'),
(4, 4, 'David Plays',    'Let''s plays and game reviews.'),
(5, 5, 'Emma Explores',  'Travel vlogs on a budget.'),
(6, 7, 'Grace Gardens',  'Growing vegetables in small spaces.');


INSERT INTO `posts` (post_id, title, body, channel_id, status, created_at) VALUES
(1, 'Welcome to the site!',     'Thanks for joining. Start by subscribing to a few channels.',   1, 'published', '2026-01-02 09:00:00'),
(2, 'Community guidelines',     'Be kind, stay on topic, and no spam in the comments.',          1, 'published', '2026-01-02 09:30:00'),
(3, 'Next project: a bookshelf','Poll: oak or pine for the next build?',                         2, 'published', '2026-01-20 17:00:00'),
(4, 'SQL series schedule',      'New episodes every Monday. Joins are up next.',                 3, 'published', '2026-02-01 10:00:00'),
(5, 'Draft: Python vs Java',    'Notes for an upcoming comparison video.',                       3, 'draft',     '2026-02-15 21:40:00'),
(6, 'Stream cancelled tonight', 'Internet is down, back tomorrow.',                              4, 'published', '2026-03-03 19:00:00'),
(7, 'Where should I go next?',  'Thinking Portugal or Vietnam for spring.',                      5, 'published', '2026-03-10 07:45:00'),
(8, 'Old seed swap post',       'This swap has ended, thanks everyone!',                         6, 'archived',  '2026-03-22 13:10:00');


INSERT INTO `videos` (video_id, title, URL, channel_id, created_at) VALUES
(1, 'How to use this site',            'https://video.example/watch?v=site001', 1, '2026-01-03 10:00:00'),
(2, 'Building a simple stool',         'https://video.example/watch?v=bob001',  2, '2026-01-12 15:00:00'),
(3, 'Sanding and finishing basics',    'https://video.example/watch?v=bob002',  2, '2026-02-09 15:00:00'),
(4, 'SQL SELECT in 10 minutes',        'https://video.example/watch?v=cand001', 3, '2026-02-02 10:00:00'),
(5, 'SQL JOINs explained',             'https://video.example/watch?v=cand002', 3, '2026-02-09 10:00:00'),
(6, 'Top 5 indie games this year',     'https://video.example/watch?v=dav001',  4, '2026-02-20 20:00:00'),
(7, 'Lisbon in 48 hours',              'https://video.example/watch?v=emma001', 5, '2026-03-01 08:00:00'),
(8, 'Tomatoes on a balcony',           'https://video.example/watch?v=grace01', 6, '2026-03-15 11:30:00');


INSERT INTO `subscribed` (user_id, channel_id, created_at) VALUES
(2, 1, '2026-01-02 12:00:00'),
(3, 1, '2026-01-02 12:30:00'),
(4, 1, '2026-01-03 08:00:00'),
(5, 1, '2026-01-04 09:15:00'),
(6, 1, '2026-01-05 19:00:00'),
(4, 3, '2026-02-03 18:20:00'),
(5, 3, '2026-02-04 07:50:00'),
(6, 3, '2026-02-05 21:00:00'),
(8, 3, '2026-02-10 13:30:00'),
(1, 2, '2026-01-15 10:10:00'),
(7, 2, '2026-01-18 16:40:00'),
(6, 4, '2026-02-21 22:05:00'),
(8, 4, '2026-02-22 23:15:00'),
(3, 5, '2026-03-02 09:00:00'),
(5, 6, '2026-03-16 12:00:00');


INSERT INTO `video_comment` (video_comment_id, title, body, user_id, video_id, created_at) VALUES
(1,  'Very helpful',        'Finally understand how playlists work.',              4, 1, '2026-01-03 14:00:00'),
(2,  'Question',            'Can I change my username later?',                     6, 1, '2026-01-04 09:30:00'),
(3,  'Great first project', 'Made this with my kids over the weekend.',            7, 2, '2026-01-13 18:00:00'),
(4,  'What wood?',          'Which wood did you use for the legs?',                1, 2, '2026-01-14 11:20:00'),
(5,  'Sandpaper grit',      'What grit do you finish with?',                       7, 3, '2026-02-10 08:15:00'),
(6,  'Clear explanation',   'Best SELECT tutorial I have watched.',                5, 4, '2026-02-02 19:45:00'),
(7,  'Typo at 4:12',        'The column name on screen is misspelled.',            8, 4, '2026-02-03 07:00:00'),
(8,  'Joins finally click', 'The Venn diagram part made it make sense.',           4, 5, '2026-02-09 20:30:00'),
(9,  'LEFT vs INNER',       'Could you do a follow-up on LEFT JOIN with NULLs?',   6, 5, '2026-02-10 12:00:00'),
(10, 'Thanks!',             'Using this for my database class.',                   2, 5, '2026-02-11 16:10:00'),
(11, 'Number 3 is great',   'Agree with this list completely.',                    8, 6, '2026-02-21 00:30:00'),
(12, 'You missed one',      'No mention of my favourite puzzle game?',             6, 6, '2026-02-21 10:45:00'),
(13, 'Beautiful city',      'Adding this to my trip list.',                        3, 7, '2026-03-01 18:00:00'),
(14, 'Food recommendations','Where was the bakery at the start?',                  1, 7, '2026-03-02 09:20:00'),
(15, 'Balcony size?',       'How much sun does your balcony get?',                 5, 8, '2026-03-15 17:40:00');


INSERT INTO `post_comment` (post_comment_id, title, body, user_id, post_id, created_at) VALUES
(1,  'Hello!',             'Happy to be here.',                                  4, 1, '2026-01-02 10:00:00'),
(2,  'Thanks',             'Looking forward to it.',                             5, 1, '2026-01-02 11:30:00'),
(3,  'Welcome everyone',   'Mods are here if you need help.',                    2, 1, '2026-01-02 12:00:00'),
(4,  'Clear rules',        'Short and easy to follow.',                          6, 2, '2026-01-03 08:45:00'),
(5,  'Question on links',  'Are links to other sites allowed?',                  8, 2, '2026-01-04 15:20:00'),
(6,  'Answer',             'Yes, as long as they are relevant to the topic.',    3, 2, '2026-01-04 16:00:00'),
(7,  'Oak',                'Oak all the way, it lasts forever.',                 1, 3, '2026-01-20 18:10:00'),
(8,  'Pine',               'Pine is cheaper for beginners.',                     7, 3, '2026-01-21 09:00:00'),
(9,  'Perfect timing',     'My class is covering joins next week too.',          4, 4, '2026-02-01 12:30:00'),
(10, 'Subqueries?',        'Will you cover subqueries in the series?',           5, 4, '2026-02-02 07:15:00'),
(11, 'No worries',         'See you tomorrow!',                                  8, 6, '2026-03-03 19:30:00'),
(12, 'Same here',          'My internet was out too.',                           6, 6, '2026-03-03 20:05:00'),
(13, 'Portugal',           'Go to Porto as well as Lisbon.',                     3, 7, '2026-03-10 10:00:00'),
(14, 'Vietnam',            'Hoi An is amazing in spring.',                       1, 7, '2026-03-10 14:25:00'),
(15, 'Thank you',          'Got some great tomato seeds from the swap.',         5, 8, '2026-03-23 08:00:00');