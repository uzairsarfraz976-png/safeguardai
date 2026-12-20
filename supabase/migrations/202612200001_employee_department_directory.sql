create table public.sg_departments (
 id uuid primary key default gen_random_uuid(),
 company_id uuid not null references public.sg_companies(id) on delete cascade,
 name text not null check (name=btrim(name) and length(name) between 1 and 100),
 unique(company_id,id)
);
create unique index sg_departments_name on public.sg_departments(company_id,lower(name));
create table public.sg_employees (
 id uuid primary key default gen_random_uuid(),
 company_id uuid not null references public.sg_companies(id) on delete cascade,
 department_id uuid not null,
 name text not null check (name=btrim(name) and length(name) between 1 and 100),
 job_title text not null default '' check(length(job_title)<=100),
 active boolean not null default true,
 foreign key(company_id,department_id) references public.sg_departments(company_id,id)
);
create index sg_employees_directory on public.sg_employees(company_id,department_id);
alter table public.sg_departments enable row level security;
revoke all on table public.sg_departments from public,anon,authenticated;
grant select, insert on public.sg_departments to authenticated;
grant update (name) on public.sg_departments to authenticated;
create policy directory_read on public.sg_departments for select to authenticated using (sg_internal.member_of(company_id,false));
create policy directory_create on public.sg_departments for insert to authenticated with check (sg_internal.member_of(company_id,true));
create policy directory_edit on public.sg_departments for update to authenticated using (sg_internal.member_of(company_id,true)) with check (sg_internal.member_of(company_id,true));
alter table public.sg_employees enable row level security;
revoke all on table public.sg_employees from public,anon,authenticated;
grant select, insert on public.sg_employees to authenticated;
grant update (name,department_id,job_title,active) on public.sg_employees to authenticated;
create policy directory_read on public.sg_employees for select to authenticated using (sg_internal.member_of(company_id,false));
create policy directory_create on public.sg_employees for insert to authenticated with check (sg_internal.member_of(company_id,true));
create policy directory_edit on public.sg_employees for update to authenticated using (sg_internal.member_of(company_id,true)) with check (sg_internal.member_of(company_id,true));