DROP TABLE IF EXISTS historia;
DROP TABLE IF EXISTS konta;
CREATE TABLE konta (
id SERIAL PRIMARY KEY,
wlasciciel VARCHAR(50) NOT NULL,
saldo NUMERIC(10, 2) NOT NULL
);
CREATE TABLE historia (
id SERIAL PRIMARY KEY,
kto VARCHAR(50),
stare_saldo NUMERIC(10, 2),
nowe_saldo NUMERIC(10, 2),
kiedy TIMESTAMP DEFAULT now()
);
INSERT INTO konta (wlasciciel, saldo) VALUES
('Anna', 1000.00),
('Jan', 500.00);
