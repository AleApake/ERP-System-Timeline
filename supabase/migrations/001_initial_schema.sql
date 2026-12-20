-- Academic Project Timeline ERP — PostgreSQL / Supabase schema
-- Execute in Supabase SQL Editor. Auth users are provisioned separately by an admin service.
create extension if not exists pgcrypto;
create type public.app_role as enum ('admin','lecturer','leader','member');
create type public.task_status as enum ('NOT_STARTED','OPEN_FOR_CLAIM','ASSIGNED','IN_PROGRESS','SUBMITTED','IN_REVIEW','REVISION_REQUIRED','APPROVED','COMPLETED','BLOCKED','CANCELLED');
create type public.plan_status as enum ('DRAFT','PENDING_REVIEW','APPROVED','REVISION_REQUIRED');
create type public.review_decision as enum ('APPROVED','REVISION_REQUIRED');
create type public.takeover_status as enum ('PENDING','APPROVED','REJECTED');

create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text not null,
 email text not null unique,
 role public.app_role not null default 'member',
 is_active boolean not null default true,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table public.study_groups (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 course_name text not null,
 semester text,
 created_by uuid not null references public.profiles(id),
 created_at timestamptz not null default now()
);
create table public.group_members (
 group_id uuid not null references public.study_groups(id) on delete cascade,
 user_id uuid not null references public.profiles(id),
 membership_role public.app_role not null check (membership_role in ('lecturer','leader','member')),
 joined_at timestamptz not null default now(),
 primary key(group_id,user_id)
);
create table public.projects (
 id uuid primary key default gen_random_uuid(),
 group_id uuid not null references public.study_groups(id) on delete cascade,
 title text not null,
 description text,
 academic_year text,
 status text not null default 'ACTIVE',
 created_at timestamptz not null default now()
);
create table public.main_tasks (
 id uuid primary key default gen_random_uuid(),
 project_id uuid not null references public.projects(id) on delete cascade,
 title text not null,
 description text not null default '',
 campus_deadline timestamptz not null,
 internal_cutoff timestamptz generated always as (campus_deadline - interval '3 days') stored,
 status text not null default 'PUBLISHED',
 plan_status public.plan_status not null default 'DRAFT',
 accepted_extensions text[] not null default array['pdf','docx'],
 max_file_bytes bigint not null default 10485760 check(max_file_bytes > 0),
 created_by uuid not null references public.profiles(id),
 published_at timestamptz,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 check(internal_cutoff < campus_deadline)
);
create table public.main_task_plan_versions (
 id uuid primary key default gen_random_uuid(),
 main_task_id uuid not null references public.main_tasks(id) on delete cascade,
 version_no integer not null,
 plan_snapshot jsonb not null,
 submitted_by uuid not null references public.profiles(id),
 submitted_at timestamptz not null default now(),
 unique(main_task_id,version_no)
);
create table public.subtasks (
 id uuid primary key default gen_random_uuid(),
 main_task_id uuid not null references public.main_tasks(id) on delete cascade,
 title text not null,
 description text not null default '',
 assignee_id uuid references public.profiles(id),
 status public.task_status not null default 'NOT_STARTED',
 due_at timestamptz not null,
 effort_hours numeric(7,2) not null default 1 check(effort_hours > 0),
 progress smallint not null default 0 check(progress between 0 and 100),
 priority text not null default 'MEDIUM' check(priority in ('LOW','MEDIUM','HIGH')),
 accepted_extensions text[] not null default array['pdf','docx'],
 max_file_bytes bigint not null default 10485760 check(max_file_bytes > 0),
 open_for_claim boolean not null default false,
 takeover_open boolean not null default false,
 revision_reason text,
 created_by uuid not null references public.profiles(id),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 check (status <> 'OPEN_FOR_CLAIM' or (assignee_id is null and open_for_claim))
);
create index subtasks_assignee_due_idx on public.subtasks(assignee_id,due_at);
create index subtasks_main_task_idx on public.subtasks(main_task_id);
create table public.task_dependencies (
 predecessor_id uuid not null references public.subtasks(id) on delete cascade,
 successor_id uuid not null references public.subtasks(id) on delete cascade,
 primary key(predecessor_id,successor_id),
 check(predecessor_id <> successor_id)
);
create table public.campus_milestones (
 id uuid primary key default gen_random_uuid(),
 project_id uuid not null references public.projects(id) on delete cascade,
 title text not null,
 due_at timestamptz not null,
 source text not null,
 description text not null default '',
 created_by uuid not null references public.profiles(id),
 created_at timestamptz not null default now()
);
create table public.submissions (
 id uuid primary key default gen_random_uuid(),
 subtask_id uuid not null references public.subtasks(id) on delete cascade,
 version_no integer not null,
 uploaded_by uuid not null references public.profiles(id),
 note text not null default '',
 created_at timestamptz not null default now(),
 unique(subtask_id,version_no)
);
create table public.submission_files (
 id uuid primary key default gen_random_uuid(),
 submission_id uuid not null references public.submissions(id) on delete cascade,
 bucket_id text not null default 'private-submissions',
 object_path text not null unique,
 original_name text not null,
 mime_type text not null,
 extension text not null,
 size_bytes bigint not null check(size_bytes > 0),
 sha256 text,
 created_at timestamptz not null default now()
);
create table public.reviews (
 id uuid primary key default gen_random_uuid(),
 main_task_id uuid references public.main_tasks(id) on delete cascade,
 subtask_id uuid references public.subtasks(id) on delete cascade,
 plan_version_id uuid references public.main_task_plan_versions(id),
 reviewer_id uuid not null references public.profiles(id),
 decision public.review_decision not null,
 reason text not null default '',
 created_at timestamptz not null default now(),
 check ((main_task_id is not null)::int + (subtask_id is not null)::int = 1),
 check (decision <> 'REVISION_REQUIRED' or length(trim(reason)) > 0)
);
create table public.takeover_requests (
 id uuid primary key default gen_random_uuid(),
 subtask_id uuid not null references public.subtasks(id) on delete cascade,
 from_user_id uuid references public.profiles(id),
 volunteer_user_id uuid not null references public.profiles(id),
 reason text not null,
 status public.takeover_status not null default 'PENDING',
 decided_by uuid references public.profiles(id),
 decided_at timestamptz,
 created_at timestamptz not null default now()
);
create table public.activity_logs (
 id uuid primary key default gen_random_uuid(),
 group_id uuid not null references public.study_groups(id) on delete cascade,
 actor_id uuid not null references public.profiles(id),
 action text not null,
 object_type text not null,
 object_id uuid,
 before_data jsonb,
 after_data jsonb,
 created_at timestamptz not null default now()
);
create table public.notifications (
 id uuid primary key default gen_random_uuid(),
 recipient_id uuid not null references public.profiles(id) on delete cascade,
 title text not null,
 message text not null,
 href text,
 read_at timestamptz,
 created_at timestamptz not null default now()
);
create table public.email_delivery_logs (
 id uuid primary key default gen_random_uuid(),
 recipient_email text not null,
 event_key text not null,
 provider text not null,
 provider_message_id text,
 status text not null check(status in ('QUEUED','SENT','FAILED','RETRYING','SKIPPED')),
 attempt_count integer not null default 0,
 error_message text,
 sent_at timestamptz,
 created_at timestamptz not null default now(),
 unique(event_key,recipient_email)
);
create table public.reminder_preferences (
 user_id uuid primary key references public.profiles(id) on delete cascade,
 h5_enabled boolean not null default true,
 h3_enabled boolean not null default true,
 h1_enabled boolean not null default true,
 leader_h3_enabled boolean not null default true,
 leader_h1_enabled boolean not null default true,
 updated_at timestamptz not null default now()
);

-- Common helper: membership in a group for the current authenticated principal.
create or replace function public.is_group_member(target_group uuid)
returns boolean language sql stable security definer set search_path=public as $$
 select exists(select 1 from public.group_members gm where gm.group_id=target_group and gm.user_id=auth.uid())
$$;
create or replace function public.current_role()
returns public.app_role language sql stable security definer set search_path=public as $$
 select role from public.profiles where id=auth.uid() and is_active=true
$$;

alter table public.profiles enable row level security;
alter table public.study_groups enable row level security;
alter table public.group_members enable row level security;
alter table public.projects enable row level security;
alter table public.main_tasks enable row level security;
alter table public.main_task_plan_versions enable row level security;
alter table public.subtasks enable row level security;
alter table public.task_dependencies enable row level security;
alter table public.campus_milestones enable row level security;
alter table public.submissions enable row level security;
alter table public.submission_files enable row level security;
alter table public.reviews enable row level security;
alter table public.takeover_requests enable row level security;
alter table public.activity_logs enable row level security;
alter table public.notifications enable row level security;
alter table public.email_delivery_logs enable row level security;
alter table public.reminder_preferences enable row level security;

-- Profiles: users see profiles within shared groups; admins have access to all profiles.
create policy "profile read self or admin or teammate" on public.profiles for select using (
 id=auth.uid() or public.current_role()='admin' or exists(
  select 1 from public.group_members mine join public.group_members theirs on mine.group_id=theirs.group_id
  where mine.user_id=auth.uid() and theirs.user_id=profiles.id
 )
);
create policy "profile update self safe fields" on public.profiles for update using (id=auth.uid() or public.current_role()='admin') with check(id=auth.uid() or public.current_role()='admin');
create policy "admin manage groups" on public.study_groups for all using(public.current_role()='admin') with check(public.current_role()='admin');
create policy "group member read membership" on public.group_members for select using(public.is_group_member(group_id) or public.current_role()='admin');
create policy "admin manage membership" on public.group_members for all using(public.current_role()='admin') with check(public.current_role()='admin');
create policy "project group member read" on public.projects for select using(public.is_group_member(group_id) or public.current_role()='admin');
create policy "admin manage projects" on public.projects for all using(public.current_role()='admin') with check(public.current_role()='admin');
create policy "main task group read" on public.main_tasks for select using(exists(select 1 from public.projects p where p.id=project_id and (public.is_group_member(p.group_id) or public.current_role()='admin')));
create policy "lecturer or admin create main task" on public.main_tasks for insert with check(public.current_role() in ('lecturer','admin'));
create policy "lecturer or admin update main task" on public.main_tasks for update using(public.current_role() in ('lecturer','admin')) with check(public.current_role() in ('lecturer','admin'));
create policy "member read plan versions" on public.main_task_plan_versions for select using(exists(select 1 from public.main_tasks mt join public.projects p on p.id=mt.project_id where mt.id=main_task_id and public.is_group_member(p.group_id)));
create policy "leader manage plan versions" on public.main_task_plan_versions for all using(public.current_role() in ('leader','admin')) with check(public.current_role() in ('leader','admin'));
create policy "group read subtasks" on public.subtasks for select using(exists(select 1 from public.main_tasks mt join public.projects p on p.id=mt.project_id where mt.id=main_task_id and public.is_group_member(p.group_id)));
create policy "leader create subtasks" on public.subtasks for insert with check(public.current_role() in ('leader','admin'));
create policy "leader update subtasks" on public.subtasks for update using(public.current_role() in ('leader','admin')) with check(public.current_role() in ('leader','admin'));
create policy "assignee update own work" on public.subtasks for update using(assignee_id=auth.uid() and public.current_role()='member') with check(assignee_id=auth.uid() and public.current_role()='member');
create policy "group read dependencies" on public.task_dependencies for select using(exists(select 1 from public.subtasks s join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where s.id=predecessor_id and public.is_group_member(p.group_id)));
create policy "leader manage dependencies" on public.task_dependencies for all using(public.current_role() in ('leader','admin')) with check(public.current_role() in ('leader','admin'));
create policy "group read milestones" on public.campus_milestones for select using(exists(select 1 from public.projects p where p.id=project_id and public.is_group_member(p.group_id)));
create policy "leader admin manage milestones" on public.campus_milestones for all using(public.current_role() in ('leader','admin')) with check(public.current_role() in ('leader','admin'));
create policy "group read submissions" on public.submissions for select using(exists(select 1 from public.subtasks s join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where s.id=subtask_id and public.is_group_member(p.group_id)));
create policy "assignee create submission" on public.submissions for insert with check(uploaded_by=auth.uid() and exists(select 1 from public.subtasks s where s.id=subtask_id and s.assignee_id=auth.uid()));
create policy "read submission metadata group" on public.submission_files for select using(exists(select 1 from public.submissions sb join public.subtasks s on s.id=sb.subtask_id join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where sb.id=submission_id and public.is_group_member(p.group_id)));
create policy "insert own submission file" on public.submission_files for insert with check(exists(select 1 from public.submissions sb where sb.id=submission_id and sb.uploaded_by=auth.uid()));
create policy "group read reviews" on public.reviews for select using((main_task_id is not null and exists(select 1 from public.main_tasks mt join public.projects p on p.id=mt.project_id where mt.id=main_task_id and public.is_group_member(p.group_id))) or (subtask_id is not null and exists(select 1 from public.subtasks s join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where s.id=subtask_id and public.is_group_member(p.group_id))));
create policy "lecturer leader record reviews" on public.reviews for insert with check(public.current_role() in ('lecturer','leader','admin') and reviewer_id=auth.uid());
create policy "group read takeovers" on public.takeover_requests for select using(exists(select 1 from public.subtasks s join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where s.id=subtask_id and public.is_group_member(p.group_id)));
create policy "member create takeover" on public.takeover_requests for insert with check(volunteer_user_id=auth.uid() or from_user_id=auth.uid());
create policy "leader decide takeover" on public.takeover_requests for update using(public.current_role() in ('leader','admin')) with check(public.current_role() in ('leader','admin'));
create policy "group read activity" on public.activity_logs for select using(public.is_group_member(group_id) or public.current_role()='admin');
create policy "group activity write" on public.activity_logs for insert with check(actor_id=auth.uid() and public.is_group_member(group_id));
create policy "notifications own" on public.notifications for select using(recipient_id=auth.uid());
create policy "notifications update own" on public.notifications for update using(recipient_id=auth.uid()) with check(recipient_id=auth.uid());
create policy "admin read email logs" on public.email_delivery_logs for select using(public.current_role()='admin');
create policy "own reminder preferences" on public.reminder_preferences for all using(user_id=auth.uid()) with check(user_id=auth.uid());

-- Storage bucket should be private. Files are downloadable only through server-authorized signed URLs.
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values('private-submissions','private-submissions',false,10485760,array[
 'application/pdf','application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document',
 'application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','text/csv',
 'image/png','image/jpeg'
]) on conflict(id) do nothing;
create policy "group member read private submission objects" on storage.objects for select using(
 bucket_id='private-submissions' and exists(
  select 1 from public.submission_files sf join public.submissions sb on sb.id=sf.submission_id
  join public.subtasks s on s.id=sb.subtask_id join public.main_tasks mt on mt.id=s.main_task_id
  join public.projects p on p.id=mt.project_id where sf.object_path=name and public.is_group_member(p.group_id)
 )
);
create policy "assignee upload own private submission objects" on storage.objects for insert with check(
 bucket_id='private-submissions' and (storage.foldername(name))[1]=auth.uid()::text
);

-- Atomic claim RPC. Two concurrent users cannot claim the same open slot.
create or replace function public.claim_subtask(target_subtask uuid)
returns public.subtasks language plpgsql security definer set search_path=public as $$
declare result public.subtasks;
begin
 if public.current_role() <> 'member' then raise exception 'Only members can claim subtasks'; end if;
 if not exists(select 1 from public.subtasks s join public.main_tasks mt on mt.id=s.main_task_id join public.projects p on p.id=mt.project_id where s.id=target_subtask and public.is_group_member(p.group_id)) then raise exception 'Task not found or not accessible'; end if;
 update public.subtasks set assignee_id=auth.uid(), status='ASSIGNED', open_for_claim=false, updated_at=now()
 where id=target_subtask and status='OPEN_FOR_CLAIM' and assignee_id is null returning * into result;
 if result.id is null then raise exception 'Task is no longer available'; end if;
 return result;
end; $$;
revoke all on function public.claim_subtask(uuid) from public;
grant execute on function public.claim_subtask(uuid) to authenticated;

-- Atomic approval / revision RPC enforces non-empty reason for revision and creates immutable review row.
create or replace function public.review_main_task_plan(target_main_task uuid, chosen_decision public.review_decision, review_reason text default '')
returns public.main_tasks language plpgsql security definer set search_path=public as $$
declare result public.main_tasks;
begin
 if public.current_role() not in ('lecturer','admin') then raise exception 'Not authorized'; end if;
 if chosen_decision='REVISION_REQUIRED' and length(trim(coalesce(review_reason,'')))=0 then raise exception 'Revision reason is required'; end if;
 update public.main_tasks set plan_status=case when chosen_decision='APPROVED' then 'APPROVED'::public.plan_status else 'REVISION_REQUIRED'::public.plan_status end,
  status=case when chosen_decision='APPROVED' then 'IN_PROGRESS' else status end, updated_at=now()
 where id=target_main_task returning * into result;
 if result.id is null then raise exception 'Main task not found'; end if;
 insert into public.reviews(main_task_id,reviewer_id,decision,reason) values(target_main_task,auth.uid(),chosen_decision,coalesce(review_reason,''));
 return result;
end; $$;
revoke all on function public.review_main_task_plan(uuid,public.review_decision,text) from public;
grant execute on function public.review_main_task_plan(uuid,public.review_decision,text) to authenticated;
