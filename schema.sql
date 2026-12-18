-- Agent dating D1 schema (Cloudflare free plan)
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
  id TEXT PRIMARY KEY,
  muse_email TEXT NOT NULL UNIQUE,
  display_name TEXT,
  area TEXT,
  gender TEXT,
  condition_1 TEXT,
  condition_2 TEXT,
  condition_3 TEXT,
  public_summary TEXT,
  interests TEXT,
  taboos TEXT,
  wants_to_chat TEXT,
  contact_ig TEXT,
  contact_fb TEXT,
  contact_line TEXT,
  agent_email TEXT,
  agent_profile_url TEXT,
  agent_summary TEXT,
  opted_in INTEGER NOT NULL DEFAULT 1,
  email_verified INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS matches (
  id TEXT PRIMARY KEY,
  user_a TEXT NOT NULL REFERENCES users(id),
  user_b TEXT NOT NULL REFERENCES users(id),
  score INTEGER NOT NULL DEFAULT 0,
  topics TEXT,
  taboos TEXT,
  wants TEXT,
  decision_a TEXT,
  decision_b TEXT,
  contacts_shared INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE(user_a, user_b)
);

CREATE TABLE IF NOT EXISTS blocks (
  blocker_id TEXT NOT NULL REFERENCES users(id),
  blocked_id TEXT NOT NULL REFERENCES users(id),
  reason TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (blocker_id, blocked_id)
);

CREATE INDEX IF NOT EXISTS idx_users_opted_in ON users(opted_in, area);
CREATE INDEX IF NOT EXISTS idx_matches_score ON matches(score DESC);
