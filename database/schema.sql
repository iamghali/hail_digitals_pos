-- Starter schema only. Authentication and transaction workflows are not yet implemented.
CREATE TABLE IF NOT EXISTS staff_users (
  id BIGSERIAL PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  username VARCHAR(60) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(30) NOT NULL CHECK (role IN ('administrator','cashier','gaming_attendant')),
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS gaming_stations (
  id VARCHAR(8) PRIMARY KEY,
  console_type VARCHAR(20) NOT NULL,
  screen_size INTEGER NOT NULL,
  rate_per_five_minutes NUMERIC(10,2) NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS sales (
  id BIGSERIAL PRIMARY KEY,
  department VARCHAR(20) NOT NULL CHECK (department IN ('printing','gaming')),
  total_amount NUMERIC(10,2) NOT NULL,
  payment_method VARCHAR(30),
  staff_user_id BIGINT REFERENCES staff_users(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sale_items (
  id BIGSERIAL PRIMARY KEY,
  sale_id BIGINT NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
  description VARCHAR(180) NOT NULL,
  quantity NUMERIC(10,2) NOT NULL DEFAULT 1,
  unit_price NUMERIC(10,2) NOT NULL,
  line_total NUMERIC(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS gaming_sessions (
  id BIGSERIAL PRIMARY KEY,
  station_id VARCHAR(8) REFERENCES gaming_stations(id),
  started_at TIMESTAMPTZ NOT NULL,
  ended_at TIMESTAMPTZ,
  amount NUMERIC(10,2),
  status VARCHAR(20) NOT NULL DEFAULT 'planned'
);

CREATE TABLE IF NOT EXISTS expenses (
  id BIGSERIAL PRIMARY KEY,
  department VARCHAR(20) NOT NULL,
  description VARCHAR(180) NOT NULL,
  amount NUMERIC(10,2) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO gaming_stations (id, console_type, screen_size, rate_per_five_minutes)
VALUES
 ('G01','PS3',32,2.00), ('G02','PS3',32,2.00),
 ('G03','PS3',32,2.00), ('G04','PS3',32,2.00),
 ('G05','PS4',43,3.00), ('G06','PS4',43,3.00),
 ('G07','PS5',50,4.00), ('G08','PS5',65,5.00)
ON CONFLICT (id) DO NOTHING;
