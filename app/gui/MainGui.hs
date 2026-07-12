{-# LANGUAGE OverloadedLabels  #-}
{-# LANGUAGE OverloadedStrings #-}

module Main where

import qualified GI.Gtk as Gtk
import Data.GI.Base
import qualified Data.Text as T

-- MENGIMPORT logik teras yang dikongsi
import Jadual (ramalanBezza, ramalanMyvi, RamalanServis)

-- Fungsi pembantu untuk memformat ramalan khusus untuk paparan GUI
formatGuiText :: [RamalanServis] -> String
formatGuiText xs = unlines $ map (\(t, km, komp) -> show t ++ "  |  " ++ show km ++ " KM  ->  " ++ show komp) (take 7 xs)

main :: IO ()
main = do
    _ <- Gtk.init Nothing

    window <- new Gtk.Window [ Gtk.windowTitle := "Penjadual Servis Kereta Pintar"
                             , Gtk.windowDefaultWidth := 600
                             , Gtk.windowDefaultHeight := 400
                             ]
    _ <- on window #destroy Gtk.mainQuit

    vbox <- new Gtk.Box [ Gtk.orientableOrientation := Gtk.OrientationVertical, Gtk.boxSpacing := 10 ]
    #add window vbox

    -- Label paparan yang akan dikemas kini secara dinamik
    labelJadual <- new Gtk.Label [ Gtk.labelLabel := "Sila klik butang di bawah untuk melihat ramalan jadual servis." ]
    #packStart vbox labelJadual True True 10

    -- Kotak susunan mendatar untuk butang-butang
    hbox <- new Gtk.Box [ Gtk.orientableOrientation := Gtk.OrientationHorizontal, Gtk.boxSpacing := 10 ]
    #packStart vbox hbox False False 10

    btnBezza <- new Gtk.Button [ Gtk.buttonLabel := "Paparkan Jadual Bezza" ]
    _ <- on btnBezza #clicked $ do
      set labelJadual [ Gtk.labelLabel := T.pack (formatGuiText ramalanBezza) ]

    btnMyvi <- new Gtk.Button [ Gtk.buttonLabel := "Paparkan Jadual Myvi (Dianjak +1 Bulan)" ]
    _ <- on btnMyvi #clicked $ do
      set labelJadual [ Gtk.labelLabel := T.pack (formatGuiText ramalanMyvi) ]

    #packStart hbox btnBezza True True 0
    #packStart hbox btnMyvi True True 0

    #showAll window
    #present window
    Gtk.main
