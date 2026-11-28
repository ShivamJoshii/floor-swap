-- Starter plan: $30/month CAD, 30 images, 1 user. Stripe product and price are created on first checkout.
insert into public.plans (id, name, sort, active, monthly_cents, annual_cents, renders_per_month, max_users, max_locations, features)
values ('starter', 'Starter', 0, true, 3000, 30000, 30, 1, 1, '["30 images a month","1 user","Proposal PDFs","Supplier catalog & tags"]'::jsonb)
on conflict (id) do nothing;
