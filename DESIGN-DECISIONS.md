# Design decisions and anti-slop constraints

## Product-specific design

- Use the supplied Clearday design tokens: `#1257E3` primary cobalt, near-white `#FCFCFE`, white cards, pale tray `#EEF2F8`, ink `#0B1220`, muted `#5A6475`; Figtree for headings and Inter for UI/body/numbers.
- Carry over the product's light, calm, information-first surface language. Do not copy the Clearday marketing-only sky panel, hero card stacks, mirrored comet flow diagram, or editorial landing-page composition into the authenticated ERP dashboard.
- Role navigation and data visibility must be clear. Members see their own tasks, claimable tasks and group timeline; only leaders see subtasks grouped under each main task.
- Use status text labels alongside color. Do not use color as the only signal.
- Use motion for modal, toast, and layout feedback. Keep core dashboard scrolling native; no Lenis override in dense tabular/task views.
- Respect reduced motion and mobile layouts.

## Hallmark / Anti-slop gates

- Build for the user's job (plan, assign, claim, submit, review, approve, rebalance), not for decorative novelty.
- No fake functionality: demo mode discloses local persistence and simulated email. Cloud upload, true auth, scheduled mail are not represented as complete.
- Every meaningful action has input validation and user feedback. Revision reason is mandatory; task claim and takeover require explicit state/approval.
- Avoid fabricated analytic precision: progress is effort-weighted and visibly described; workload is an indicator, not a performance score.
- Keep focus states, keyboard-operable controls, reduced motion, responsive layouts and text status labels.
- Preserve historical submissions and record activity rather than replacing history.

## Prototype acceptance scope

- Switch among admin, lecturer, leader and member seed accounts.
- Create main tasks / subtasks / milestones and demo accounts.
- Main task plan approve/revise, requiring reason for revision.
- Open-for-claim and member claim workflow.
- Member progress updates, allowed-extension upload metadata and version history.
- Leader reviews submissions and returns revision or approves.
- Takeover volunteer and leader decision flow.
- Reminder preference controls and outgoing email event simulation.
- Export local workspace state as JSON and reset demo data.
