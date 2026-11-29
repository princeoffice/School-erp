# Northstar Education ERP Suite

This package contains two separate English-language website demos:
- `school-erp/` — School ERP
- `coaching-erp/` — Coaching ERP

## Run locally
Open each folder's `index.html` in a modern browser, or serve the folder:
```bash
python -m http.server 8000
```
Then visit `http://localhost:8000/school-erp/` and `http://localhost:8000/coaching-erp/` from the parent folder.

## Demo login
- Access code: `demo123`
- Choose any role from the role dropdown.
- The demo is intentionally password-light and is NOT production authentication.

## Included
- Separate branded applications and navigation
- Role selection at demo login
- Dashboard overview and sample data
- Add/search students
- Attendance marking
- Fee ledger and mark-paid action
- Coaching enquiry capture and follow-up
- Demo notification centre and automation simulation
- CSV export
- White-label name and accent colour settings
- Browser localStorage persistence

## Important production requirements
This is a functional front-end MVP/demo, not a secure multi-user SaaS deployment. Browser localStorage is not a shared server database. Before selling or storing real student data:
1. Add server-side authentication and role-based authorization.
2. Use a hosted database (e.g. Supabase/PostgreSQL) with institution/tenant isolation and row-level security.
3. Add server APIs for all create/update operations and audit logs.
4. Connect approved WhatsApp/SMS/email providers and obtain required consent.
5. Configure backups, access policies, privacy notice, retention/deletion, and security testing.
6. Validate fee, attendance, examination and report calculations with each client.

The role selector demonstrates the intended roles but does not yet restrict pages/actions by role. Do not use real student or payment information in this demo.

## Suggested next build phase
- Supabase schema + secure auth
- Real role permissions
- Multi-tenant white-label setup
- WhatsApp/email workflows via n8n
- Parent/student portals and downloadable receipts/results
