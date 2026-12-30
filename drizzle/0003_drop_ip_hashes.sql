-- Stop keeping anything derived from visitors' IP addresses. Nothing read these columns; dropping them also
-- deletes the hashes already stored, which were unsalted SHA-256 and so reversible for IPv4 addresses.
ALTER TABLE "installations" DROP COLUMN IF EXISTS "last_seen_ip_hash";--> statement-breakpoint
ALTER TABLE "download_clicks" DROP COLUMN IF EXISTS "last_seen_ip_hash";--> statement-breakpoint
ALTER TABLE "download_leads" DROP COLUMN IF EXISTS "last_seen_ip_hash";
