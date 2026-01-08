-- Schema: Solo Leveling MVP (Supabase / Postgres)

-- users: note Supabase also manages auth.users; this is profile extension
CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  auth_uid text UNIQUE, -- uid from Supabase Auth
  name text,
  email text UNIQUE,
  avatar_url text,
  level integer NOT NULL DEFAULT 1,
  xp integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- task_templates: system or user-created task types
CREATE TABLE IF NOT EXISTS task_templates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text,
  difficulty text CHECK (difficulty IN ('easy','medium','hard')) DEFAULT 'easy',
  base_xp integer NOT NULL DEFAULT 10,
  estimated_minutes integer DEFAULT 10,
  category text,
  created_by text DEFAULT 'system', -- 'system' or user id
  created_at timestamptz NOT NULL DEFAULT now()
);

-- user_tasks: actual tasks assigned/created per user
CREATE TABLE IF NOT EXISTS user_tasks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  template_id uuid REFERENCES task_templates(id) ON DELETE SET NULL,
  title text NOT NULL,
  description text,
  status text CHECK (status IN ('todo','active','completed')) DEFAULT 'todo',
  started_at timestamptz,
  completed_at timestamptz,
  earned_xp integer DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- progress_logs: record actions for audit / history
CREATE TABLE IF NOT EXISTS progress_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  user_task_id uuid REFERENCES user_tasks(id) ON DELETE CASCADE,
  action text NOT NULL, -- e.g., 'started','completed','created'
  meta jsonb,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- badges (optional)
CREATE TABLE IF NOT EXISTS badges (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  key text UNIQUE,
  title text,
  description text,
  icon_url text,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- user_badges
CREATE TABLE IF NOT EXISTS user_badges (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  badge_id uuid REFERENCES badges(id) ON DELETE CASCADE,
  awarded_at timestamptz NOT NULL DEFAULT now()
);
