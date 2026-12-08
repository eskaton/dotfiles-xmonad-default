module XMonad.Additions.Keys (
   programsMap, browser, xmobar, extraKeys, extraMouseBindings
) where

import qualified Data.Map as M
import qualified XMonad.StackSet as W
import System.Info (os)
import XMonad
import XMonad.Additions.Layout

lbin :: String
lbin
    | os == "freebsd" = "/usr/local/bin"
    | otherwise       = "/usr/bin"

xmobar home = lbin ++ "/xmobar -i " ++ home ++ "/.xmobar.d/icons ~/.xmobarrc"
firefox = lbin ++ "/firefox"
chrome :: String
chrome
    | os == "freebsd" = lbin ++ "/chrome"
    | otherwise       = lbin ++ "/chromium"
gvim = lbin ++ "/gvim"

browser = chrome

extraKeys = []

extraMouseBindings = []

programsMap home = M.fromList $ [
        ((0, xK_c), spawn chrome)
      , ((0, xK_f), spawn firefox)
      , ((0, xK_g), spawn gvim)
      ]
