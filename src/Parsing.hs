{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-MLH-4-1-compressor-hedi.bannour
-- File description:
-- Parsing
-}

module Parsing (Args(..), parseArgs, isInt) where

import System.Environment (getArgs)
import System.Exit (exitWith, ExitCode(..))

data Args = Args
  { nVal  :: Int
  , lVal  :: Float
  , file  :: String
  } deriving (Show)

isInt :: [Char] -> Bool
isInt ('-':s) = isNatural s
isInt s = isNatural s

isNatural :: [Char] -> Bool
isNatural s = not (null s) && all (`elem` ['0'..'9']) s

isFloat :: String -> Bool
isFloat s =
  case reads s :: [(Float, String)] of
    [(_, "")] -> '.' `elem` s
    _         -> False

getArgValue :: String -> [String] -> Maybe String
getArgValue key args =
  case dropWhile (/= key) args of
    (_:value:_) -> Just value
    _           -> Nothing

parseArgs :: IO Args
parseArgs = do
  args <- getArgs
  case (getArgValue "-n" args, getArgValue "-l" args, getArgValue "-f" args) of
    (Just n, Just l, Just f) ->
      if isNatural n && (read n :: Int) > 0 && isFloat l
        then return (Args (read n) (read l) f)
        else exitWith (ExitFailure 84)
    _ -> exitWith (ExitFailure 84)
