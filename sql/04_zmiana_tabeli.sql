-- Jeśli tabela jest zablokowana dłużej niż 2 sekundy, następuje przerwanie pracy
SET lock_timeout = '2s';
-- Zmiana typu istniejącej kolumny wymusza przebudowę całej tabeli i blokuje wszystkie sesje
ALTER TABLE konta ALTER COLUMN saldo TYPE NUMERIC(14, 2);
