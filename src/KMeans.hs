{-
-- EPITECH PROJECT, 2025
-- B-FUN-400-MLH-4-1-compressor-hedi.bannour
-- File description:
-- KMeans
-}

module KMeans (kMeans) where

import System.Random (randomRIO)
import Data.List (minimumBy)
import Data.Ord (comparing)
import Control.Monad (replicateM)
import System.Exit (exitWith, ExitCode(..))
import ParsingFile (Color(..), Point(..))

randomColor :: IO Color
randomColor = do
    r <- randomRIO (0, 255)
    g <- randomRIO (0, 255)
    b <- randomRIO (0, 255)
    return $ Color r g b

createClusters :: Int -> IO [Color]
createClusters n = replicateM n randomColor

cDist :: Color -> Color -> Float
cDist (Color r1 g1 b1) (Color r2 g2 b2) =
    sqrt $ fromIntegral 
        ( (r1 - r2) ^ (2 :: Int)
        + (g1 - g2) ^ (2 :: Int)
        + (b1 - b2) ^ (2 :: Int)
        )

assignPoints :: [Color] -> [Point] -> [(Color, [Point])]
assignPoints cl p =
    let assign point = (minimumBy (comparing (cDist (color point))) cl, point)
    in map (\c -> (c, map snd $ filter ((== c) . fst) $ map assign p)) cl

meanColor :: [Color] -> Color
meanColor [] = Color 0 0 0
meanColor c =
    let len = fromIntegral (length c) :: Double
        (totalR, totalG, totalB) =
            foldr (\(Color r g b) (tr, tg, tb) -> 
                (tr + r, tg + g, tb + b)) 
            (0, 0, 0)
            c
    in Color (round $ fromIntegral totalR / len)
             (round $ fromIntegral totalG / len)
             (round $ fromIntegral totalB / len)

updateClusters :: [(Color, [Point])] -> [(Color, [Point])]
updateClusters clusters = 
    map (\(_, ps) -> 
        (meanColor $ map color ps, ps)) clusters

exitWithError :: IO a
exitWithError =
    putStrLn "Error: K-means did not converge in 100 iterations."
    >> exitWith (ExitFailure 84)


maximumChange :: [(Color, [Point])] -> [(Color, [Point])] -> Float
maximumChange old new =
    maximum [cDist c1 c2 | ((c1, _), (c2, _)) <- zip old new]

kMeansLoop :: [Point] -> Float -> [(Color, [Point])] -> Int -> IO [(Color, [Point])]
kMeansLoop points threshold clusters iteration
    | iteration > 100 = exitWithError
    | hasConverged = return newClusters
    | otherwise = kMeansLoop points threshold newClusters (iteration + 1)
  where
    newClusters = updateClusters $ assignPoints (map fst clusters) points
    hasConverged = maximumChange clusters newClusters <= threshold

kMeans :: [Point] -> Int -> Float -> IO [(Color, [Point])]
kMeans points numClusters convergenceThreshold = do
    initialClusters <- createClusters numClusters
    kMeansLoop points convergenceThreshold (zip initialClusters (repeat [])) 0

