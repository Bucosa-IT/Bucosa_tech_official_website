ALTER TABLE members ADD COLUMN membership_type TEXT NOT NULL DEFAULT 'active_member' CHECK(membership_type IN ('active_member','alumni','participant'));
ALTER TABLE members ADD COLUMN student_origin TEXT NOT NULL DEFAULT 'main_campus' CHECK(student_origin IN ('main_campus','kampala_campus'));
ALTER TABLE members ADD COLUMN whatsapp_number TEXT NOT NULL DEFAULT '';
ALTER TABLE projects ADD COLUMN project_status TEXT NOT NULL DEFAULT 'research' CHECK(project_status IN ('research','ongoing','deployed'));
ALTER TABLE projects ADD COLUMN development_progress TEXT NOT NULL DEFAULT '[]';
ALTER TABLE projects ADD COLUMN final_dns_url TEXT NOT NULL DEFAULT '';
CREATE TABLE IF NOT EXISTS project_team_members (
 project_id INTEGER NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
 member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(project_id,member_id)
);
CREATE INDEX IF NOT EXISTS idx_project_team_member ON project_team_members(member_id);
