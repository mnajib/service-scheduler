module Main where

import Brick
import Brick.Widgets.Border (borderWithLabel)
import Brick.Widgets.Center (center)
import Graphics.Vty (Event(EvKey), Key(KChar), defAttr)

-- MENGIMPORT logik teras yang dikongsi
import Jadual (ramalanBezza, ramalanMyvi, RamalanServis)

-- Keadaan TUI (State)
data PilihanKereta = PaparBezza | PaparMyvi

-- Fungsi pembantu untuk menukar senarai ramalan data menjadi teks satu baris
formatRamalan :: [RamalanServis] -> String
formatRamalan xs = unlines $ map (\(t, km, komp) -> show t ++ " | " ++ show km ++ " KM -> " ++ show komp) (take 7 xs)

-- Melukis Paparan TUI berasaskan aliran data sebenar
drawUi :: PilihanKereta -> [Widget ()]
drawUi keadaan = [ center ui ]
  where
    tajuk = case keadaan of
              PaparBezza -> " Jadual Servis Real-Time: Perodua Bezza (Auto) "
              PaparMyvi  -> " Jadual Servis Real-Time: Perodua Myvi (Manual) "

    isiKandungan = case keadaan of
                     PaparBezza -> str $ formatRamalan ramalanBezza ++ "\n[Tekan 'M': Myvi | 'Q': Keluar]"
                     PaparMyvi  -> str $ formatRamalan ramalanMyvi  ++ "\n[Tekan 'B': Bezza | 'Q': Keluar]"

    ui = borderWithLabel (str tajuk) (padAll 1 isiKandungan)

-- Mengendalikan Tindakan Papan Kekunci
appEvent :: BrickEvent () Event -> EventM () PilihanKereta ()
appEvent (VtyEvent (EvKey (KChar 'b') [])) = put PaparBezza
appEvent (VtyEvent (EvKey (KChar 'm') [])) = put PaparMyvi
appEvent (VtyEvent (EvKey (KChar 'q') [])) = halt
appEvent _ = return ()

app :: App PilihanKereta Event ()
app = App { appDraw = drawUi
          , appChooseCursor = showFirstCursor
          , appHandleEvent = appEvent
          , appStartEvent = return ()
          , appAttrMap = const (attrMap defAttr [])
          }

main :: IO ()
main = do
    _ <- defaultMain app PaparBezza
    return ()
