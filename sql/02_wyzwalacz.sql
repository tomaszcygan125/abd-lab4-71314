-- 1. Funkcja, która wykona się przy każdej zmianie salda
CREATE OR REPLACE FUNCTION zapisz_historie()
RETURNS TRIGGER AS $$
BEGIN
-- Wstawienie do tabeli 'historia' nazwy właściciela (OLD.wlasciciel),
-- starego salda (OLD.saldo) oraz nowego salda (NEW.saldo)
INSERT INTO historia (kto, stare_saldo, nowe_saldo)
VALUES ( 'abc' , 123 , 321 ); -- <--- UZUPELNIJ TE TRZY WARTOŚCI
RETURN NEW;
END;
$$ LANGUAGE plpgsql;
-- 2. Podpięcie funkcji pod tabelę 'konta' (po każdej aktualizacji wiersza)
CREATE TRIGGER trg_historia_salda
AFTER UPDATE ON konta
FOR EACH ROW
EXECUTE FUNCTION zapisz_historie();
