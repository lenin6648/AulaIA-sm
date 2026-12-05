-- Esquema inicial. Revisar roles parentales y políticas antes de producción.
create extension if not exists pgcrypto;

create table if not exists public.student_profiles (
  id uuid primary key default gen_random_uuid(),
  auth_user_id uuid not null unique references auth.users(id) on delete cascade,
  grade text not null default '3 ESO',
  region text not null default 'Comunidad de Madrid',
  preferred_voice text not null default 'marin',
  created_at timestamptz not null default now()
);

create table if not exists public.subjects (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  name text not null,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  unique(profile_id, name)
);

create table if not exists public.study_documents (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  subject_id uuid references public.subjects(id) on delete set null,
  title text not null,
  source_type text not null check (source_type in ('student_notes','school_material','official_curriculum','past_exam','other')),
  storage_path text not null,
  mime_type text not null,
  processing_status text not null default 'pending'
    check (processing_status in ('pending','processing','ready','needs_review','failed')),
  created_at timestamptz not null default now()
);

create table if not exists public.document_pages (
  id uuid primary key default gen_random_uuid(),
  document_id uuid not null references public.study_documents(id) on delete cascade,
  page_number integer not null check (page_number > 0),
  extracted_text text,
  confidence numeric(4,3),
  review_required boolean not null default false,
  created_at timestamptz not null default now(),
  unique(document_id, page_number)
);

create table if not exists public.learning_topics (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  subject_id uuid references public.subjects(id) on delete set null,
  title text not null,
  status text not null default 'pending'
    check (status in ('pending','in_progress','review','provisional_mastery')),
  mastery_estimate numeric(4,3),
  next_review_at timestamptz,
  updated_at timestamptz not null default now()
);

create table if not exists public.study_sessions (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  subject_id uuid references public.subjects(id) on delete set null,
  topic_id uuid references public.learning_topics(id) on delete set null,
  summary text not null,
  next_step text,
  created_at timestamptz not null default now()
);

create table if not exists public.exercise_results (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  topic_id uuid references public.learning_topics(id) on delete set null,
  exercise_type text not null,
  score numeric(5,2),
  feedback_summary text,
  evidence jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.learning_memory (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.student_profiles(id) on delete cascade,
  memory_type text not null check (memory_type in ('strength','difficulty','preference','goal','next_step')),
  subject_id uuid references public.subjects(id) on delete set null,
  topic_id uuid references public.learning_topics(id) on delete set null,
  content text not null,
  evidence jsonb not null default '{}'::jsonb,
  expires_at timestamptz,
  created_at timestamptz not null default now()
);

-- RLS: acceso del propio usuario autenticado. Para acceso parental se añadirá
-- una tabla parent_student_links con consentimiento y políticas específicas.
alter table public.student_profiles enable row level security;
alter table public.subjects enable row level security;
alter table public.study_documents enable row level security;
alter table public.document_pages enable row level security;
alter table public.learning_topics enable row level security;
alter table public.study_sessions enable row level security;
alter table public.exercise_results enable row level security;
alter table public.learning_memory enable row level security;

create policy "profile own select" on public.student_profiles
for select using (auth.uid() = auth_user_id);
create policy "profile own update" on public.student_profiles
for update using (auth.uid() = auth_user_id) with check (auth.uid() = auth_user_id);

create policy "subjects own all" on public.subjects
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

create policy "documents own all" on public.study_documents
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

create policy "pages own all" on public.document_pages
for all using (exists(select 1 from public.study_documents d join public.student_profiles p on p.id=d.profile_id where d.id=document_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.study_documents d join public.student_profiles p on p.id=d.profile_id where d.id=document_id and p.auth_user_id=auth.uid()));

create policy "topics own all" on public.learning_topics
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

create policy "sessions own all" on public.study_sessions
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

create policy "results own all" on public.exercise_results
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

create policy "memory own all" on public.learning_memory
for all using (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()))
with check (exists(select 1 from public.student_profiles p where p.id=profile_id and p.auth_user_id=auth.uid()));

-- IMPORTANTE:
-- 1) Crear bucket privado `student-materials` y políticas de Storage por profile_id.
-- 2) Añadir tabla de relación adulto responsable/alumna con consentimiento verificable.
-- 3) No usar service-role key desde el navegador.
-- 4) Auditar RLS y Storage antes de producción.
