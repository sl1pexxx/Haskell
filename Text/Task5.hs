import GHC.IO.Encoding (setLocaleEncoding)
import System.IO



main :: IO ()
main = do
    setLocaleEncoding utf8
    titles <- readFile "headings.txt"
    cp866 <- mkTextEncoding "CP866"
    withFile "headings_cp866.txt" WriteMode $ \file -> do
        hSetEncoding file cp866
        hPutStr file titles