module Jadual 
    ( Komponen(..)
    , Tarikh(..)
    , RamalanServis
    , ramalanBezza
    , ramalanMyvi
    ) where

-- Tambah import ini untuk membolehkan penggabungan 5 aliran jujukan serentak
import Data.List (zipWith5)

-- ===================================================================
-- 1. Definisi ADT (Algebraic Data Types) & Jenis Data Ringkas
-- ===================================================================
data Komponen = MinyakEnjin
              | AirFilter
              | CabinFilter
              | MinyakGearbox
              | PenapisGearbox
              | MinyakBrek
              | PowerSteeringFluid
              | SparkPlug
              | Coolant
              | FuelFilter
              deriving (Show, Eq)

data Tarikh = T Int Int Int deriving (Eq)

-- Mengubah cara tarikh dipaparkan supaya mengikut format YYYY-MM-DD
instance Show Tarikh where
    show (T thn bln hri) = show thn ++ "-" ++ pad (show bln) ++ "-" ++ pad (show hri)
      where pad s = if length s == 1 then "0" ++ s else s

type BarisServis = (Int, [Komponen])
type RamalanServis = (Tarikh, Int, [Komponen])

-- ===================================================================
-- 2. Logik Kalendar Tulen (Pure Calendar Logic)
-- ===================================================================
tambahEnamBulan :: Tarikh -> Tarikh
tambahEnamBulan (T thn bln hri)
  | bln + 6 > 12 = T (thn + 1) (bln + 6 - 12) hri
  | otherwise    = T thn (bln + 6) hri

-- ===================================================================
-- 3. Penjanaan Denyutan Isyarat Komponen (Infinite Streams via Lazy Evaluation)
-- ===================================================================
kitaranEnjin   :: [Bool]
kitaranEnjin   = cycle [True]                                     -- Kitaran 10k (Nisbah 1)

kitaranUdara   :: [Bool]
kitaranUdara   = cycle [False, True]                              -- Kitaran 20k (Nisbah 2)

kitaranGearAT  :: [Bool]
kitaranGearAT  = cycle [False, False, False, True]                -- Kitaran 40k (Nisbah 4)

kitaranGearMT  :: [Bool]
kitaranGearMT  = cycle [False, False, False, True]                -- Kitaran 40k (Nisbah 4)

kitaranMegaBZ  :: [Bool]
kitaranMegaBZ  = cycle [False, False, False, False, False, False, False, True] -- Kitaran 80k (Nisbah 8)

kitaranMegaMV  :: [Bool]
kitaranMegaMV  = cycle [False, False, False, False, False, False, False, True] -- Kitaran 80k (Nisbah 8)

-- ===================================================================
-- 4. Fungsi Pencantuman Item Mengikut Logik Kenderaan
-- ===================================================================
gabungBezza :: Int -> Bool -> Bool -> Bool -> Bool -> BarisServis
gabungBezza langkah me pu gb mg = (langkah * 10000, tugas)
  where
    tugas = concat [ if me then [MinyakEnjin] else []
                   , if pu then [AirFilter, CabinFilter] else []
                   , if gb then [MinyakGearbox, MinyakBrek] else []
                   , if mg then [PenapisGearbox, Coolant, SparkPlug] else []
                   ]

gabungMyvi :: Int -> Bool -> Bool -> Bool -> Bool -> BarisServis
gabungMyvi langkah me au gb mf = (langkah * 10000, tugas)
  where
    tugas = concat [ if me then [MinyakEnjin] else []
                   , if au then [AirFilter] else []
                   , if gb then [MinyakGearbox, MinyakBrek, PowerSteeringFluid, SparkPlug, Coolant] else []
                   , if mf then [FuelFilter] else []
                   ]

-- ===================================================================
-- 5. Kompilasi Jujukan Jadual Komponen Tanpa Henti
-- ===================================================================
jadualBezza :: [BarisServis]
jadualBezza = zipWith5 gabungBezza [1..] kitaranEnjin kitaranUdara kitaranGearAT kitaranMegaBZ

jadualMyvi :: [BarisServis]
jadualMyvi = zipWith5 gabungMyvi [1..] kitaranEnjin kitaranUdara kitaranGearMT kitaranMegaMV

-- ===================================================================
-- 6. Aliran Tarikh Masa Hadapan (Menerapkan Strategi Pilihan B)
-- ===================================================================
tarikhMulaBezza :: Tarikh
tarikhMulaBezza = T 2026 7 5

-- Pilihan B: Menunda kitaran Myvi seterusnya sebanyak +1 bulan dari asas Julai (Bulan 7 -> Bulan 8)
tarikhMulaMyviPilihanB :: Tarikh
tarikhMulaMyviPilihanB = T 2026 8 4

aliranTarikhBezza :: [Tarikh]
aliranTarikhBezza = iterate tambahEnamBulan tarikhMulaBezza

aliranTarikhMyvi :: [Tarikh]
aliranTarikhMyvi = iterate tambahEnamBulan tarikhMulaMyviPilihanB

-- ===================================================================
-- 7. Eksport Aliran Ramalan Akhir (Forecasted Streams)
-- ===================================================================
-- Menggunakan `drop 1` kerana kitaran 10k km yang pertama telah pun selesai dilaksanakan pada Julai 2026
ramalanBezza :: [RamalanServis]
ramalanBezza = zipWith (\t (km, komp) -> (t, km, komp)) (drop 1 aliranTarikhBezza) (drop 1 jadualBezza)

ramalanMyvi :: [RamalanServis]
ramalanMyvi = zipWith (\t (km, komp) -> (t, km, komp)) (drop 1 aliranTarikhMyvi) (drop 1 jadualMyvi)
