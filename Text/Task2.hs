import GHC.IO.Encoding (setLocaleEncoding)
import System.IO

main :: IO ()
main = do
    setLocaleEncoding utf8
    html <- readFile "L1.html"
    let numbered = zip [1 :: Int ..] (lines html)
    let result = [line | (n, line) <- numbered, n `mod` 3 == 0]
    writeFile "third_lines.txt" (unlines result)