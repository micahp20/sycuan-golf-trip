-- Shared hole scores for the Christmas Cup. Applied to the free
-- sycuan-golf-trip Supabase project. The site uses the public
-- publishable key only. There is no service-role key in the repo.

create table public.cup_scores (
  match_id text not null,
  player_id text not null,
  hole smallint not null,
  gross smallint not null,
  updated_at timestamptz not null default now(),
  primary key (match_id, player_id, hole),
  constraint cup_scores_match_chk check (match_id in (
    'fri-1144-f-pat-micah','fri-1144-f-chase-nate','fri-1144-b-pat-chase','fri-1144-b-nate-micah',
    'fri-1155-f-twig-ma','fri-1155-f-jordan-mike','fri-1155-b-twig-jordan','fri-1155-b-ma-mike',
    'sat-0910-f','sat-0910-b','sat-0921-f','sat-0921-b',
    'sun-0932-f-pat-jordan','sun-0932-f-chase-mike','sun-0932-b-pat-mike','sun-0932-b-jordan-chase',
    'sun-0943-f-twig-micah','sun-0943-f-nate-ma','sun-0943-b-twig-nate','sun-0943-b-micah-ma',
    'mon-0932-f','mon-0932-b','mon-0943-f','mon-0943-b'
  )),
  constraint cup_scores_player_chk check (player_id in ('pat','twig','jordan','nate','chase','micah','mike','ma')),
  constraint cup_scores_hole_chk check (hole between 1 and 18),
  constraint cup_scores_gross_chk check (gross between 1 and 15)
);

alter table public.cup_scores enable row level security;

grant select, insert, update, delete on public.cup_scores to anon;

create policy cup_scores_read on public.cup_scores
  for select to anon
  using (true);

create policy cup_scores_insert on public.cup_scores
  for insert to anon
  with check (true);

create policy cup_scores_update on public.cup_scores
  for update to anon
  using (true)
  with check (true);

create policy cup_scores_delete on public.cup_scores
  for delete to anon
  using (true);

alter publication supabase_realtime add table public.cup_scores;
