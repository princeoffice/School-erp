
-- PostgreSQL / Supabase starter schema. Review and harden policies before production.
create extension if not exists pgcrypto;
create table institutions (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  institution_type text not null check (institution_type in ('school','coaching')),
  brand_color text default '#176b55',
  created_at timestamptz default now()
);
create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  institution_id uuid not null references institutions(id) on delete cascade,
  full_name text not null,
  role text not null,
  created_at timestamptz default now()
);
create table students (
  id uuid primary key default gen_random_uuid(),
  institution_id uuid not null references institutions(id) on delete cascade,
  admission_no text not null,
  full_name text not null,
  group_name text,
  phone text,
  status text default 'active',
  created_at timestamptz default now(),
  unique(institution_id, admission_no)
);
create table attendance (
  id uuid primary key default gen_random_uuid(),
  institution_id uuid not null references institutions(id) on delete cascade,
  student_id uuid not null references students(id) on delete cascade,
  attendance_date date not null,
  status text not null check (status in ('present','absent','late','leave')),
  marked_by uuid references profiles(id),
  unique(student_id, attendance_date)
);
create table fee_records (
  id uuid primary key default gen_random_uuid(),
  institution_id uuid not null references institutions(id) on delete cascade,
  student_id uuid not null references students(id) on delete cascade,
  amount numeric(12,2) not null check (amount >= 0),
  due_date date,
  status text not null default 'due' check (status in ('due','paid','partial','overdue')),
  created_at timestamptz default now()
);
create table enquiries (
  id uuid primary key default gen_random_uuid(),
  institution_id uuid not null references institutions(id) on delete cascade,
  full_name text not null,
  phone text,
  interested_course text,
  status text default 'new',
  next_follow_up_at timestamptz,
  created_at timestamptz default now()
);
create table notifications (
  id uuid primary key default gen_random_uuid(),
  institution_id uuid not null references institutions(id) on delete cascade,
  recipient text,
  channel text not null,
  message text not null,
  status text default 'queued',
  created_at timestamptz default now()
);
alter table institutions enable row level security;
alter table profiles enable row level security;
alter table students enable row level security;
alter table attendance enable row level security;
alter table fee_records enable row level security;
alter table enquiries enable row level security;
alter table notifications enable row level security;

-- Production RLS policies must be added after deciding exact role matrix.
-- Do not expose service-role keys in browser code.
