-- Shots of an end: GET /matches/{id}/ends/{n}/shots (and by-name,
-- /ends/{n}/shots/{total_shot_number}, /shots/by-post-state/{id}) join
-- shot_info to state on post_shot_state_id. Without this index each of them
-- reads the whole shot_info table, so they slow down as games accumulate.
--
-- Migrations run in a transaction, so this can't be CONCURRENTLY: shot
-- inserts wait while it builds, once, when a server with it first starts.
CREATE INDEX IF NOT EXISTS idx_shot_info_post_shot_state
  ON shot_info (post_shot_state_id);
