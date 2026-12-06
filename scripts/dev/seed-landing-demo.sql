-- Demo data for the public landing page screenshots (src/DiscordBot.Bot/wwwroot/images/landing/).
-- Every name and number here is invented; the landing page labels its screenshots as demo data.
-- Run after the app has started once on an empty PostgreSQL database (migrations applied, default admin seeded):
--   PGPASSWORD=postgres psql -h localhost -U postgres -d discordbot_landing -f scripts/dev/seed-landing-demo.sql
BEGIN;

INSERT INTO "Guilds" ("Id", "Name", "JoinedAt", "IsActive", "Prefix") VALUES
  (123456789012345678, 'Pixel Pirates', now() - interval '210 days', true, NULL),
  (223456789012345678, 'Late Night Study Hall', now() - interval '140 days', true, NULL),
  (323456789012345678, 'Friday Raid Night', now() - interval '45 days', true, NULL)
ON CONFLICT DO NOTHING;

INSERT INTO "GuildAudioSettings" ("GuildId", "AudioEnabled", "CreatedAt", "UpdatedAt", "SilentPlayback", "EnableMemberPortal")
SELECT g, true, now(), now(), false, true
FROM unnest(ARRAY[123456789012345678, 223456789012345678, 323456789012345678]::bigint[]) AS g
ON CONFLICT DO NOTHING;

WITH names(n, u) AS (
  SELECT row_number() OVER (), u FROM unnest(ARRAY[
    'sam','riley','juniper','okafor','mika','theo','priya','dex','lumen','harper',
    'quinn','marlow','ada','basil','cyra','ezra','fern','gus','iris','jett',
    'kit','lenny','moss','nova','otto','pax','rook','sable','tamsin','umi',
    'vale','wren','xan','yuki','zed','bram','cleo','dune','echo','fable',
    'gale','hollis','indy','jules','kai','luca','mira','nils','orla','pip']) AS u)
INSERT INTO "Users" ("Id", "Username", "Discriminator", "FirstSeenAt", "LastSeenAt", "GlobalDisplayName")
SELECT 500000000000000000 + n, u, '0', now() - (n * 3 || ' days')::interval, now() - (n || ' hours')::interval, initcap(u)
FROM names ON CONFLICT DO NOTHING;

INSERT INTO "GuildMembers" ("GuildId", "UserId", "JoinedAt", "Nickname", "LastActiveAt", "LastCachedAt", "IsActive")
SELECT g.id, 500000000000000000 + n, now() - (n * 2 || ' days')::interval, NULL, now() - (n || ' hours')::interval, now(), true
FROM generate_series(1, 50) AS n
JOIN (VALUES (123456789012345678::bigint, 1), (223456789012345678::bigint, 2), (323456789012345678::bigint, 3)) AS g(id, k)
  ON (k = 1) OR (k = 2 AND n % 2 = 0) OR (k = 3 AND n % 3 = 0)
ON CONFLICT DO NOTHING;

INSERT INTO "CommandLogs" ("Id", "GuildId", "UserId", "CommandName", "ExecutedAt", "ResponseTimeMs", "Success", "ErrorMessage")
SELECT gen_random_uuid(),
       (ARRAY[123456789012345678, 123456789012345678, 223456789012345678, 323456789012345678]::bigint[])[1 + n % 4],
       500000000000000001 + (n * 7 % 50),
       (ARRAY['play','tts','remind','vox','sounds','warn','rat','balance','play','tts','userinfo','leaderboard'])[1 + n % 12],
       now() - ((n * 13) % (7 * 24 * 60) || ' minutes')::interval,
       25 + (n * 37) % 340, n % 23 <> 0,
       CASE WHEN n % 23 = 0 THEN 'Not connected to a voice channel' END
FROM generate_series(1, 640) AS n
WHERE NOT EXISTS (SELECT 1 FROM "CommandLogs");

INSERT INTO "Sounds" ("Id", "GuildId", "Name", "FileName", "FileSizeBytes", "DurationSeconds", "UploadedAt", "PlayCount")
SELECT gen_random_uuid(), 123456789012345678, s, replace(s, ' ', '-') || '.mp3', 40000 + i * 9000, d, now() - (i || ' days')::interval, p
FROM (VALUES (1,'airhorn',1.8,412),(2,'rimshot',1.2,268),(3,'sad trombone',3.1,233),(4,'applause',4.6,190),
             (5,'drumroll',3.9,151),(6,'gg wp',1.4,147),(7,'bruh',0.9,139),(8,'level up',2.2,118),
             (9,'dramatic chord',2.7,96),(10,'crickets',3.3,88),(11,'ding',0.6,74),(12,'victory fanfare',5.2,61),
             (13,'boo',1.5,43),(14,'record scratch',1.1,38),(15,'wilhelm',1.3,29),(16,'tada',1.7,22)) AS v(i, s, d, p)
WHERE NOT EXISTS (SELECT 1 FROM "Sounds");

INSERT INTO "ModerationCases" ("Id", "CaseNumber", "GuildId", "TargetUserId", "ModeratorUserId", "Type", "Reason", "Duration", "CreatedAt")
SELECT gen_random_uuid(), i, 123456789012345678, 500000000000000000 + t, 500000000000000001, ty, r, du, now() - (i * 9 || ' hours')::interval
FROM (VALUES (1, 41, 0, 'Spamming invite links in #general', NULL::interval),
             (2, 41, 3, 'Repeated spam after warning', interval '1 hour'),
             (3, 37, 0, 'Off-topic posting in #announcements', NULL),
             (4, 33, 1, 'Harassing another member', NULL),
             (5, 29, 0, 'Mic spam in Lounge voice', NULL)) AS v(i, t, ty, r, du)
WHERE NOT EXISTS (SELECT 1 FROM "ModerationCases");

-- A month of older cases so the moderation trend chart has a shape
INSERT INTO "ModerationCases" ("Id", "CaseNumber", "GuildId", "TargetUserId", "ModeratorUserId", "Type", "Reason", "Duration", "CreatedAt")
SELECT gen_random_uuid(), 5 + n, 123456789012345678, 500000000000000010 + (n * 3 % 40), 500000000000000002,
       (ARRAY[0,0,0,3,0,1,0,3,2,0])[1 + n % 10], 'Demo case ' || n,
       CASE WHEN (ARRAY[0,0,0,3,0,1,0,3,2,0])[1 + n % 10] = 3 THEN interval '30 minutes' END,
       now() - ((1 + (n * 7) % 28) || ' days')::interval - ((n * 5) % 24 || ' hours')::interval
FROM generate_series(1, 34) AS n
WHERE (SELECT count(*) FROM "ModerationCases") < 10;

INSERT INTO "Reminders" ("Id", "GuildId", "ChannelId", "UserId", "Message", "TriggerAt", "CreatedAt", "Status", "DeliveredAt")
SELECT gen_random_uuid(), 123456789012345678, 600000000000000001, 500000000000000000 + i, m, now() + (i * 5 || ' hours')::interval, now() - interval '1 day', 0, NULL
FROM (VALUES (1, 'Raid sign-ups close tonight'), (2, 'Water the server plant'), (3, 'Movie night vote'), (4, 'Renew the event channel')) AS v(i, m)
WHERE NOT EXISTS (SELECT 1 FROM "Reminders");

INSERT INTO "ScheduledMessages" ("Id", "GuildId", "ChannelId", "Title", "Content", "Frequency", "IsEnabled", "NextExecutionAt", "CreatedAt", "CreatedBy", "UpdatedAt")
SELECT gen_random_uuid(), 123456789012345678, 600000000000000001, t, c, f, true, now() + interval '1 day', now(), 'demo', now()
FROM (VALUES ('Weekly game night', 'Game night starts in an hour. Join the Lounge!', 4), ('Daily check-in', 'What are you playing today?', 3)) AS v(t, c, f)
WHERE NOT EXISTS (SELECT 1 FROM "ScheduledMessages");

-- Auto-moderation review queue
INSERT INTO "FlaggedEvents" ("Id", "GuildId", "UserId", "ChannelId", "RuleType", "Severity", "Description", "Evidence", "Status", "ActionTaken", "CreatedAt")
SELECT gen_random_uuid(), 123456789012345678, 500000000000000000 + u, 600000000000000001, r, sv, d, e, st, a, now() - (h || ' minutes')::interval
FROM (VALUES (44, 0, 2, 'Posted the same invite link 6 times in 20 seconds', '{"messages":6,"window":"20s"}', 0, NULL, 12),
             (47, 1, 1, 'Message matched the blocked words filter', '{"matched":"[redacted]"}', 0, NULL, 48),
             (12, 2, 3, '9 accounts joined within one minute', '{"joins":9,"window":"60s"}', 0, NULL, 95),
             (38, 0, 1, 'Repeated mentions of @everyone', '{"mentions":4}', 3, 'Muted 30 minutes', 260),
             (21, 1, 0, 'Link to an unknown domain', '{"domain":"example.invalid"}', 1, NULL, 610),
             (33, 0, 0, 'Rapid emoji spam in #memes', '{"messages":5}', 2, NULL, 1300)) AS v(u, r, sv, d, e, st, a, h)
WHERE NOT EXISTS (SELECT 1 FROM "FlaggedEvents");

COMMIT;
