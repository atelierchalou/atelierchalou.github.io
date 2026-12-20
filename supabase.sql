-- À coller dans Supabase > SQL Editor > Run
create table comments (
  id bigint generated always as identity primary key,
  photo_id text not null,
  name text not null check (char_length(name) between 1 and 40),
  text text not null check (char_length(text) between 1 and 500),
  approved boolean not null default false,
  created_at timestamptz not null default now()
);

alter table comments enable row level security;

-- Les visiteurs ne voient que les commentaires validés
create policy "lecture des commentaires valides" on comments
  for select using (approved = true);

-- Les visiteurs peuvent proposer un commentaire, toujours en attente
create policy "proposer un commentaire" on comments
  for insert with check (approved = false);
