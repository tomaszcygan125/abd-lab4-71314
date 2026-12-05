-- Ustawienie 8 sekund zapasu, aby krótka transakcja zdążyła się zakończyć
SET lock_timeout = '8s';
-- Dodanie nowej kolumny nie przepisuje całej tabeli
ALTER TABLE konta ADD COLUMN saldo_nowe NUMERIC(14, 2);
-- Przepisanie danych do nowej kolumny (nie blokuje odczytów SELECT)
UPDATE konta SET saldo_nowe = saldo;
