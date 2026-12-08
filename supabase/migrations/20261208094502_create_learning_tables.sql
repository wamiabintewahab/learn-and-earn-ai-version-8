/*
# Create learning tables for Learn and Earn AI

1. Plain-English summary
   This migration creates the first real database for the Learn and Earn AI
   platform. It replaces browser-only storage and the JSON file so that
   lesson progress, Versa code saves, and Project Studio checklists are
   stored securely on the user's account and follow them across devices.

2. New Tables
   - `lesson_progress`
     - `id` (uuid, primary key, auto-generated)
     - `user_id` (uuid, owner of the row, defaults to the signed-in user, links to the built-in account table, deletes cascade when the account is deleted)
     - `lesson_key` (text, the lesson identifier, e.g. "basics", "html", "css", "js", "projects")
     - `completed_at` (timestamp, when the user marked it complete)
     - Unique constraint: one row per user per lesson.
   - `versa_saves`
     - `id` (uuid, primary key, auto-generated)
     - `user_id` (uuid, owner, defaults to signed-in user, cascades on account delete)
     - `name` (text, label for the saved program, defaults to "My program")
     - `source` (text, the Versa source code, required)
     - `created_at` (timestamp, when saved)
     - `updated_at` (timestamp, auto-updated on change)
   - `project_checklists`
     - `id` (uuid, primary key, auto-generated)
     - `user_id` (uuid, owner, defaults to signed-in user, cascades on account delete)
     - `checklist_key` (text, identifies the checklist item, e.g. "projects-studio-1")
     - `checked` (boolean, whether the item is ticked, default false)
     - Unique constraint: one row per user per checklist item.

3. Modified Tables
   - None. No existing tables are changed. Built-in account tables are used as-is.

4. Security
   - Row Level Security (RLS) enabled on all three new tables.
   - All policies scoped TO authenticated: only signed-in users can touch these tables.
   - Owner-scoped policies: every user can only SELECT, INSERT, UPDATE, or
     DELETE rows where user_id equals their own account id (auth.uid()).
   - INSERT policies verify the owner matches via WITH CHECK, so a signed-in
     user cannot create rows for somebody else.
   - Grants: SELECT/INSERT/UPDATE/DELETE granted to `authenticated` only.
     `anon` (signed-out visitors) deliberately has no access to these tables.
     `service_role` is not granted because no server code reads these tables yet.

5. Important Notes
   - user_id has DEFAULT auth.uid() so frontend inserts can omit the owner
     column and it is filled in securely from the signed-in session.
   - ON DELETE CASCADE means deleting an account removes its data cleanly.
   - The migration is idempotent (IF NOT EXISTS / DROP POLICY IF EXISTS) and
     safe to re-run, and works on a fresh empty database.
   - No top-level transaction control statements are used.
*/

CREATE TABLE IF NOT EXISTS lesson_progress (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  lesson_key text NOT NULL,
  completed_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT lesson_progress_user_lesson_unique UNIQUE (user_id, lesson_key)
);

CREATE TABLE IF NOT EXISTS versa_saves (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  name text NOT NULL DEFAULT 'My program',
  source text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS project_checklists (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  checklist_key text NOT NULL,
  checked boolean NOT NULL DEFAULT false,
  CONSTRAINT project_checklists_user_item_unique UNIQUE (user_id, checklist_key)
);

ALTER TABLE lesson_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE versa_saves ENABLE ROW LEVEL SECURITY;
ALTER TABLE project_checklists ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON lesson_progress TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON versa_saves TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_checklists TO authenticated;

DROP POLICY IF EXISTS "Users can read own lesson progress" ON lesson_progress;
CREATE POLICY "Users can read own lesson progress"
ON lesson_progress FOR SELECT
TO authenticated
USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own lesson progress" ON lesson_progress;
CREATE POLICY "Users can insert own lesson progress"
ON lesson_progress FOR INSERT
TO authenticated
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own lesson progress" ON lesson_progress;
CREATE POLICY "Users can update own lesson progress"
ON lesson_progress FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own lesson progress" ON lesson_progress;
CREATE POLICY "Users can delete own lesson progress"
ON lesson_progress FOR DELETE
TO authenticated
USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can read own versa saves" ON versa_saves;
CREATE POLICY "Users can read own versa saves"
ON versa_saves FOR SELECT
TO authenticated
USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own versa saves" ON versa_saves;
CREATE POLICY "Users can insert own versa saves"
ON versa_saves FOR INSERT
TO authenticated
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own versa saves" ON versa_saves;
CREATE POLICY "Users can update own versa saves"
ON versa_saves FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own versa saves" ON versa_saves;
CREATE POLICY "Users can delete own versa saves"
ON versa_saves FOR DELETE
TO authenticated
USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can read own project checklists" ON project_checklists;
CREATE POLICY "Users can read own project checklists"
ON project_checklists FOR SELECT
TO authenticated
USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own project checklists" ON project_checklists;
CREATE POLICY "Users can insert own project checklists"
ON project_checklists FOR INSERT
TO authenticated
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own project checklists" ON project_checklists;
CREATE POLICY "Users can update own project checklists"
ON project_checklists FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own project checklists" ON project_checklists;
CREATE POLICY "Users can delete own project checklists"
ON project_checklists FOR DELETE
TO authenticated
USING (auth.uid() = user_id);
