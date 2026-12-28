{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-MLH-4-1-compressor-hedi.bannour
-- File description:
-- Utils
-}

module Utils (printClusters) where

import ParsingFile (Color(..), Point(..))

sColor :: Color -> String
sColor (Color r g b) = "(" ++ show r ++ "," ++ show g ++ "," ++ show b ++ ")"

sPoint :: Point -> String
sPoint (Point x' y' c) = "(" ++ show x' ++ "," ++ show y' ++ ") " ++ sColor c

printClusters :: [(Color, [Point])] -> IO ()
printClusters = mapM_ printCluster
  where
    printCluster (c, points) = do
        putStrLn "--"
        putStrLn (sColor c)
        putStrLn "-"
        mapM_ (putStrLn . sPoint) points
