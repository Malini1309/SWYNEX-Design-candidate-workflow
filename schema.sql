-- SWYNEX - Candidate Workflow Schema
-- Simulated recruitment portal, mock data only
-- 24 records, APPLICATION-0001 to APPLICATION-0024

CREATE TABLE applications (
  application_id TEXT PRIMARY KEY,
  role TEXT NOT NULL CHECK (role IN ('owner', 'agent', 'requester')),
  status TEXT NOT NULL CHECK (status IN ('open', 'pending', 'closed')),
  submitted_date TEXT NOT NULL,
  reviewer_role TEXT NOT NULL CHECK (reviewer_role IN ('recruiter', 'viewer'))
);

-- Notes
-- application_id is the primary key because every record is unique.
-- role is the candidate-side role: owner, agent, or requester.
-- reviewer_role is separate: recruiter or viewer.
-- status is open, pending, or closed only. No other stages were invented.
-- submitted_date is a simulated label, Submitted Date 1 to 5.
-- It is stored as TEXT because it is not a real date.
-- viewer is read-only. Only recruiter can change status.
-- closed is a final state and cannot be reopened.
-- That transition rule is checked in http://workflow.md, not by this table alone.

-- Example rows from the mock data pattern
-- INSERT INTO applications VALUES ('APPLICATION-0001', 'owner', 'open', 'Submitted Date 1', 'recruiter');
-- INSERT INTO applications VALUES ('APPLICATION-0002', 'agent', 'pending', 'Submitted Date 2', 'viewer');
