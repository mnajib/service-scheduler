module Main where

-- Mengimport logik teras yang dikongsi daripada direktori src/
import Jadual (ramalanBezza, ramalanMyvi)

-- Fungsi pembantu untuk mencetak baris jadual dengan format yang kemas
paparBaris :: (Show a, Show b, Show c) => (a, b, [c]) -> IO ()
paparBaris (tarikh, km, komponen) = do
    putStrLn $ "  " ++ show tarikh ++ "  |  " ++ show km ++ " KM  -->  " ++ show komponen

-- Fungsi utama untuk memandu output CLI
main :: IO ()
main = do
    putStrLn "========================================================="
    putStrLn "   SISTEM PENJADUALAN SERVIS PINTAR (MOD CLI TRADISIONAL)  "
    putStrLn "========================================================="

    -- Memaparkan 7 kitaran masa hadapan untuk Bezza (Sehingga Servis Mega 80k)
    putStrLn "\n>>> JADUAL RAMALAN SERVIS: PERODUA BEZZA 1.3 AUTO"
    putStrLn "  Tarikh      |  Perbatuan  |  Komponen Yang Perlu Ditukar"
    putStrLn "  -------------------------------------------------------"
    mapM_ paparBaris (take 7 ramalanBezza)

    putStrLn "\n---------------------------------------------------------"

    -- Memaparkan 7 kitaran masa hadapan untuk Myvi (Mengandungi Anjakan Pilihan B)
    putStrLn "\n>>> JADUAL RAMALAN SERVIS: PERODUA MYVI 1.3 MANUAL (DIANJAK +1 BULAN)"
    putStrLn "  Tarikh      |  Perbatuan  |  Komponen Yang Perlu Ditukar"
    putStrLn "  -------------------------------------------------------"
    mapM_ paparBaris (take 7 ramalanMyvi)

    putStrLn "\n========================================================="
    putStrLn " Nota: Jadual di atas dioptimumkan pada kitaran 80,000 KM."
    putStrLn "       Sila patuhi penanda Bulan/Tahun jika perbatuan rendah."
    putStrLn "========================================================="
