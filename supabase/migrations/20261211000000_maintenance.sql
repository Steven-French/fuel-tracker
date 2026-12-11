-- Optional maintenance (TDEE) calories, used for the "~days to goal" estimate on Today.
-- Additive only: adds a nullable column; no existing data is changed.
alter table public.profiles add column if not exists maintenance_calories double precision
  check (maintenance_calories is null or (maintenance_calories >= 500 and maintenance_calories <= 10000));

notify pgrst, 'reload schema';
