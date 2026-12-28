{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-MLH-4-1-compressor-hedi.bannour
-- File description:
-- Main
-}

module Main (main) where
import System.Exit (exitWith, ExitCode(..))
import ParsingFile (parseFile) 
import Parsing (Args(..), parseArgs)
import Control.Monad (when)
import KMeans (kMeans)
import Utils (printClusters)

main :: IO ()
main = do
    args <- parseArgs
    points <- parseFile (file args)
    when (null points) (exitWith (ExitFailure 84))

    clusters <- kMeans points (nVal args) (lVal args)
    printClusters clusters
