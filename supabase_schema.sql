-- ==========================================================
-- SKEMA DATABASE MIE KOCEK (SUPABASE / POSTGRESQL)
-- Cara pakai: Buka Supabase -> SQL Editor -> New Query ->
-- tempel seluruh isi file ini -> klik Run.
-- ==========================================================

-- 1. Tabel Kode Transaksi Spin (1x Pakai)
create table if not exists public.spin_codes (
  code text primary key,
  status text not null default 'ready' check (status in ('ready', 'handed', 'used')),
  created_at timestamptz not null default now(),
  used_at timestamptz
);

-- 2. Tabel Voucher Hadiah Pembeli
create table if not exists public.vouchers (
  id text primary key,
  label text not null,
  rule text not null,
  cost integer not null default 0,
  expiry text not null,
  claimed boolean not null default false,
  claimed_at text,
  used boolean not null default false,
  owner_name text not null default 'Pembeli',
  created_at timestamptz not null default now()
);

-- 3. Tabel Papan Peringkat Bersama
create table if not exists public.leaderboard (
  device_id text not null,
  game_type text not null check (game_type in ('catch', 'shake')),
  name text not null,
  score integer not null default 0,
  updated_at timestamptz not null default now(),
  primary key (device_id, game_type)
);

-- 4. Tabel Pengaturan & Kuota Jackpot Bersama
create table if not exists public.app_settings (
  id integer primary key default 1 check (id = 1),
  jackpot_cap integer not null default 1,
  jackpot_used integer not null default 0,
  total_spins integer not null default 0,
  qr_url text
);

insert into public.app_settings (id, jackpot_cap, jackpot_used, total_spins)
values (1, 1, 0, 0)
on conflict (id) do nothing;

-- ==========================================================
-- INDEX RINGAN UNTUK PENCARIAN CEPAT
-- ==========================================================
create index if not exists idx_vouchers_status on public.vouchers (used, claimed, created_at desc);
create index if not exists idx_leaderboard_rank on public.leaderboard (game_type, score desc);

-- ==========================================================
-- AKTIFKAN RLS (ROW LEVEL SECURITY) + KEBIJAKAN AKSES WEB
-- ==========================================================
alter table public.spin_codes enable row level security;
alter table public.vouchers enable row level security;
alter table public.leaderboard enable row level security;
alter table public.app_settings enable row level security;

drop policy if exists "spin_codes_all" on public.spin_codes;
create policy "spin_codes_all" on public.spin_codes for all using (true) with check (true);

drop policy if exists "vouchers_all" on public.vouchers;
create policy "vouchers_all" on public.vouchers for all using (true) with check (true);

drop policy if exists "leaderboard_all" on public.leaderboard;
create policy "leaderboard_all" on public.leaderboard for all using (true) with check (true);

drop policy if exists "app_settings_all" on public.app_settings;
create policy "app_settings_all" on public.app_settings for all using (true) with check (true);
