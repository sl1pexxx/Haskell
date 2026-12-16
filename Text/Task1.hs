import GHC.IO.Encoding (setLocaleEncoding)
import System.IO

main :: IO ()
main = do
  setLocaleEncoding utf8
  html <- readFile "L1.html"
  print (length (filter (== '<') html))
