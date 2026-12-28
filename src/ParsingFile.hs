{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-MLH-4-1-compressor-hedi.bannour
-- File description:
-- Parsing
-}

module ParsingFile (Color(..), Point(..), parseFile) where

import Control.Exception (IOException, try)
import System.Exit (exitWith, ExitCode(..))
import Parsing (isInt)

data Color = Color { red :: Int, green :: Int, blue :: Int } deriving (Show)
data Point = Point { x :: Int, y :: Int, color :: Color } deriving (Show)

instance Eq Color where
    (Color r1 g1 b1) == (Color r2 g2 b2) = r1 == r2 && g1 == g2 && b1 == b2

instance Ord Color where
    compare (Color r1 g1 b1) (Color r2 g2 b2) =
        compare (r1, g1, b1) (r2, g2, b2)

readInt :: [Char] -> Maybe Int
readInt [] = Nothing
readInt s
    | isInt s   = Just (read s :: Int)
    | otherwise = Nothing

parseLine :: String -> IO Point
parseLine line = 
    case words line of
        [p, c] -> case (parsePoint p, parseColor c) of
            (Just (a, o), Just (r, g, b)) -> return (Point a o (Color r g b))
            _ -> exitWith (ExitFailure 84)
        _ -> exitWith (ExitFailure 84)

parsePoint :: String -> Maybe (Int, Int)
parsePoint ('(' : s) = case map readInt 
    (words [if c == ',' || c == ')' then ' ' else c | c <- s]) of
    [Just a, Just o] -> Just (a, o)
    _ -> Nothing
parsePoint _ = Nothing

parseColor :: String -> Maybe (Int, Int, Int)
parseColor ('(' : s) = case map readInt 
    (words [if c == ',' || c == ')' then ' ' else c | c <- s]) of
    [Just r, Just g, Just b]
        | all (\v -> v >= 0 && v <= 255) [r, g, b] -> Just (r, g, b)
    _ -> Nothing
parseColor _ = Nothing

parseFile :: FilePath -> IO [Point]
parseFile filePath = do
    result <- try (readFile filePath) :: IO (Either IOException String)
    case result of
        Right content -> mapM parseLine (lines content)
        Left _ -> exitWith (ExitFailure 84)
