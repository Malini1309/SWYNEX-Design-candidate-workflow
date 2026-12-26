SWYNEX - Design Candidate Workflow

Recruitment portal (simulated) - Task 1

Objective
Design a candidate workflow and a data schema for a simulated recruitment portal, using only the supplied mock data. No real candidate data is used.

Inputs Used
- Practice Data / Mock Input: 24 records
- Fields: application_id, role, status, submitted_date, reviewer_role
- Statuses found: open, pending, closed
- Candidate roles found: owner, agent, requester
- Reviewer roles found: recruiter, viewer

Files in This Repository
- http://README.md - this explanation
- http://workflow.md - states, transitions, and permissions
- http://schema.sql - database schema design
- http://validation.csv - 3 validation cases with expected and observed results
- http://practice-data.csv - copy of the supplied simulated input

Assumptions
1. role means the candidate-side role (owner/agent/requester), because reviewer_role is given separately.
2. submitted_date is a simulated label (Submitted Date 1 to 5), not a real date, so sorting by real date is not possible.
3. closed is a final state. A closed application cannot be reopened.
4. viewer is read-only. Only recruiter can change status.
5. No name, email, resume, or job title fields exist in the input, so none were invented.

Decisions
- Used only the 3 statuses present in the data: open, pending, closed.
- Did not invent interview, offer, or rejected stages, because they are not in the input.
- application_id is the primary key, because every record has a unique APPLICATION-0001 to APPLICATION-0024.
- Added CHECK constraints so invalid status or role values cannot be inserted.

Limitations
- Simulated dates cannot be used for real ageing or SLA reports.
- No candidate identity, job, or interview data is available.
- No audit history table was in the input; status change history would need a separate table in a real system.
- Validation is manual against the 24 records, not automated software testing.

Validation Summary
3 cases were checked in http://validation.csv: a valid recruiter transition, a blocked viewer transition, and a blocked reopening of a closed application. All 3 passed.
