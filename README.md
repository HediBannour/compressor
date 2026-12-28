# Image Compressor

Reduces the number of colors of an image with the K-means algorithm, in Haskell. It reads a list of pixels, groups them around `n` colors, and prints each average color followed by its pixels.

- **Team:** 2 students
- **My part:** reading the options and the pixel file, with error handling (`src/Parsing.hs`, `src/ParsingFile.hs`), and most of `app/Main.hs`. The K-means algorithm was written by my teammate; I split it into smaller functions.

## Build and run

Requirements: [Stack](https://docs.haskellstack.org/) (it downloads the right GHC).

```sh
make
./imageCompressor -n 2 -l 0.8 -f pixels.txt
```

- `-n`: number of colors in the result
- `-l`: the loop stops when no color moves more than this distance (written with a decimal point)
- `-f`: the pixel file, one pixel per line: `(x,y) (r,g,b)`

```
(0,0) (250,10,10)
(0,1) (246,14,6)
(1,0) (10,14,246)
(1,1) (6,16,244)
```

## Known limit

The first colors are picked at random. When one of them attracts no pixel, it stays black and the result has one useful color less: run it again.

---

School project at Epitech (France). More projects: [hedibannour.com](https://hedibannour.com/#projects)
