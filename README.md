# Academic Workspace — Project Timeline ERP

A role-based academic project coordination workspace. Prototype seed data is included; Supabase production schema and setup are in `supabase/`.

## Stack

- Next.js App Router + React + TypeScript
- Supabase Auth, PostgreSQL, Row Level Security, private Storage (production integration scaffold)
- Motion for UI transitions; GSAP/ScrollTrigger and Lenis are listed for optional public/onboarding pages. The dense dashboard deliberately keeps native scrolling for accessibility and predictable keyboard/table behavior.
- Clearday visual language from the provided `DESIGN.md`: cobalt blue, near-white surfaces, Figtree + Inter, quiet borders, restrained depth.

## Run locally

```bash
npm.cmd install
copy .env.example .env.local
npm.cmd run dev
```

Open http://localhost:3000. The demo is available without Supabase credentials.

## Demo accounts

All demo accounts use `demo123`.

| Role | Email |
|---|---|
| Administrator | admin@demo.academic |
| Dosen Pembimbing | dosen@demo.academic |
| Ketua Kelompok | ketua@demo.academic |
| Anggota — Alya | alya@demo.academic |
| Anggota — Dimas | dimas@demo.academic |
| Anggota — Nadia | nadia@demo.academic |

## Demo mode limitations

The prototype uses browser localStorage to persist actions. A chosen upload is validated and its metadata is recorded. The original file can be previewed in a new browser tab during the current session using a temporary object URL; the file bytes are not uploaded to a cloud service and the preview link is not retained after refresh. Notifications and email reminders are represented by in-app events / simulated email records. Scheduled H-5/H-3/H-1 delivery requires a configured email provider and cron/scheduler.

## Revisi UX dan alur kerja

- Theme preference (`Light` / `Dark`) now applies to the workspace globally and is persisted in localStorage.
- Account/logout actions are in the top-right account menu.
- Admin navigation includes all main modules and admin can create groups, accounts, main tasks, subtasks, manage milestones, review and inspect audit activity.
- Groups are selectable when creating accounts and main tasks; task visibility and PIC choices are scoped by group for non-admin users.
- Lecturer review queue shows only final main-task submissions from the group leader. The leader uploads one consolidated final document after coordinating subtask results.
- Members see only approved subtask submissions in their archive.
- PIC filtering is available in the subtask list. Leaders/admins can directly transfer PIC responsibility; the previous and new PIC receive simulated email events and the action is logged.
- Claiming an open task opens its detail first; the member confirms with “Setujui & ambil tugas”.
- File formats are selected from dropdown options.
- The initial workspace loader uses a morphing animation.

## Supabase setup

1. Create a Supabase project.
2. Run `supabase/migrations/001_initial_schema.sql` in Supabase SQL Editor.
3. Configure `.env.local` using `.env.example`.
4. Create users in Supabase Auth, then provision `profiles`, `study_groups`, `group_members`, `projects` records. Do not expose `SUPABASE_SERVICE_ROLE_KEY` in browser code.
5. Keep Storage bucket `private-submissions` private. Production upload/download must validate extension, MIME and file signature on server; use signed URLs after checking group membership.
6. Add server routes / Edge Functions for authenticated task mutations, role checks, immutable audit logs, signed URL creation, transactional state changes and notification dispatch.
7. Configure a scheduled job to find unfinished active tasks at H-5/H-3/H-1. Use unique `(event_key, recipient_email)` log entries to suppress duplicates; exclude completed/cancelled tasks. Include leader notifications at H-3 and H-1.
8. Configure Resend (or institutional SMTP) credentials as server-only secrets and verify sending domain.

## Important business rules

- Main task deadline = campus deadline. Internal cutoff = campus deadline minus 3 calendar days.
- Subtask deadlines must not exceed the main task internal cutoff.
- Main task breakdown must be submitted for lecturer approval; revision requires a reason.
- Member claim should use a database transaction / `claim_subtask` RPC to prevent concurrent double claim.
- Takeover is not automatic: volunteer first, leader approves, then assignee changes while history remains.
- Progress is effort-weighted: `SUM(progress * effort_hours) / SUM(effort_hours)`.
- Submission versions are additive; old versions must not be overwritten.

## Notes

This is a functional front-end demo and a backend integration scaffold, not a deployed production service. Review and complete the server actions/policies before using real student data.

## Reminder scheduling contract

A production scheduled worker should run in `Asia/Jakarta` and calculate exact reminder dates from each internal due date. For each active task:

- PIC gets H-5, H-3 and H-1 (where enabled);
- leader gets H-3 and H-1 (where enabled);
- skip `APPROVED`, `COMPLETED`, and `CANCELLED`;
- use a unique idempotency key per `(task_id, offset, recipient_id, due_at)`;
- record `QUEUED/SENT/FAILED/RETRYING/SKIPPED` in `email_delivery_logs`;
- deep-link to the task route and require sign-in before reading task/file details.

The `/api/reminders` endpoint is deliberately fail-closed and returns a setup response until the scheduled worker/provider integration is implemented. Never expose service-role or email-provider secrets to the browser.
