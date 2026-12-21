# Revisi Website PKM — 20 Desember 2026

## Implemented in this revision

1. Theme preference applies globally to the workspace (light/dark) and persists in localStorage.
2. Account/logout moved to the top-right account menu; sidebar no longer contains the account/logout control.
3. Admin navigation expanded to include main tasks, subtasks, timeline/milestones, submissions/review, takeovers, reports, audit log, and settings.
4. Admin can create groups. Group selection is included when creating demo accounts and main tasks.
5. Non-admin task visibility and PIC assignment are scoped to the user's group.
6. Lecturer/admin review queue displays final main-task submissions only. Leader/admin can upload the consolidated final main-task document; lecturer/admin can approve or request revision with a required reason.
7. Member submission view is an archive containing approved subtasks only.
8. Added PIC filter and direct PIC transfer with simulated email events to the old and new PIC plus activity log.
9. Open-for-claim tasks open their detail first and require explicit confirmation to claim.
10. File format fields changed to dropdowns.
11. Added morphing workspace loader.
12. Member controls are hidden while a submission is under review or after approval.

## Important demo limitations

- This remains a localStorage front-end demo, not a production-ready multi-tenant system.
- Uploaded bytes are held temporarily in browser memory for same-session preview only. A refresh/relogin does not preserve the original uploaded bytes. File metadata remains in localStorage.
- Browser preview depends on the browser's support for the file type. PDF and image previews are generally supported; Office/draw.io documents may download or open through a local handler rather than render inline.
- Email events are simulated; no email provider is configured.
- Group isolation is a front-end demo rule. Production authorization must be enforced with server-side checks and Supabase Row Level Security, not only client-side filtering.
- No production-grade file scanning, signed URL flow, immutable audit database, transaction-safe takeover, or scheduled reminder worker is included yet.

## Validation performed

- `node scripts/check-syntax.cjs` passed for all listed TS/TSX source files.
- A full Next.js build and TypeScript typecheck could not be run in this environment because project dependencies are not installed. Run `npm.cmd install`, then `npm.cmd run typecheck` and `npm.cmd run build` locally.

## Login refinement — 21 Dec 2026
- Replaced the static `WELCOME BACK` label with `SELAMAT DATANG, [nama depan]`, resolved from the account email entered on the login screen.
- Added a password visibility toggle with accessible show/hide labels.
- Added a `Lupa password?` dialog explaining the secure recovery policy: admins must not reveal existing passwords; users should request a reset.
- Clarified that automated email recovery requires production Supabase Auth integration. The current demo dialog is informational and does not send a real reset email.


## Revision 3 — Akses progres berbobot untuk Ketua Kelompok
- Menambahkan izin `reports` untuk role Ketua Kelompok.
- Menambahkan menu `Laporan Progres` pada sidebar Ketua Kelompok.
- Membatasi data laporan Ketua Kelompok pada kelompoknya sendiri.
- Menggunakan cakupan data laporan yang sama untuk perhitungan progres berbobot di dashboard.
