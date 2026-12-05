-- 1. Przelew 200 zł od Anny do Jana (jako jedna niepodzielna transakcja)
BEGIN;
UPDATE konta SET saldo = saldo - 200.00 WHERE wlasciciel = 'Anna';
UPDATE konta SET saldo = saldo + 200.00 WHERE wlasciciel = 'Jan';
COMMIT;
-- 2. Transakcja z punktem zapisu (SAVEPOINT)
BEGIN;
-- Poprawna operacja: Anna wpłaca 100 zł (ma teraz 900 zł)
UPDATE konta SET saldo = saldo + 100.00 WHERE wlasciciel = 'Anna';
-- Utworzenie punktu kontrolnego
SAVEPOINT przed_pomylka;
-- Pomyłka kasjera: omyłkowo odjęto Annie 500 zł zamiast 50 zł
UPDATE konta SET saldo = saldo - 500.00 WHERE wlasciciel = 'Anna';
-- Cofnięcie do punktu kontrolnego (pomyłka zostaje anulowana)
ROLLBACK TO SAVEPOINT przed_pomylka;
-- Wykonanie poprawnej operacji: odjęcie 50 zł (Anna ma 850 zł)
UPDATE konta SET saldo = saldo - 50.00 WHERE wlasciciel = 'Anna';
COMMIT;
