SWYNEX - Candidate Workflow

States
Only 3 statuses are used, because only these 3 are in the mock data:
- open: application is active and not yet decided
- pending: application is waiting for review
- closed: application is finished, final state

Allowed Transitions
1. open to pending - recruiter only
2. pending to open - recruiter only
3. open to closed - recruiter only
4. pending to closed - recruiter only

Blocked Transitions
1. closed to open - blocked for everyone, closed is final
2. closed to pending - blocked for everyone, closed is final
3. Any status change by viewer - blocked, viewer is read-only
4. open to open, pending to pending, closed to closed - no change, not a transition

Permissions
- recruiter: can view applications, can change status using allowed transitions
- viewer: can view applications only, cannot change status
- owner, agent, requester: these are candidate-side roles in the data, they do not change status in this design

Rules
- application_id must be unique, APPLICATION-0001 to APPLICATION-0024 in the mock data
- status must be open, pending, or closed only
- role must be owner, agent, or requester only
- reviewer_role must be recruiter or viewer only
- submitted_date is a simulated label, Submitted Date 1 to 5, so it cannot be used for real date sorting

Example
APPLICATION-0011, status open, reviewer_role recruiter
Recruiter can move it open to pending. This is allowed.
Viewer cannot move it. This is blocked.


