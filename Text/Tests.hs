import System.Directory
import System.Process
import System.FilePath
import System.IO
import Control.Exception (bracket)

check name result =
  if result then putStrLn (name ++ ": OK")
  else error (name ++ ": ошибка")

main :: IO ()
main = do
  folder <- getCurrentDirectory
  temp <- getTemporaryDirectory

  bracket
    (do
      (path, h) <- openTempFile temp "haskell-tests"
      hClose h
      removeFile path
      createDirectory path
      return path)
    removePathForcibly
    (\path -> withCurrentDirectory path $ do
      writeFile "L1.html" (unlines
        [ "<h1>First</h1>"
        , "<a href=\"https://example.com\">Link</a>"
        , "third"
        , "<H2>Second</H2>"
        , "fifth"
        , "sixth"
        ])

      result <- readProcess (folder </> "task1") [] ""
      check "Task1" (result == "6\n")

      callProcess (folder </> "task2") []
      result2 <- readFile "third_lines.txt"
      check "Task2" (result2 == "third\nsixth\n")

      callProcess (folder </> "task3") []
      result3 <- readFile "urls.txt"
      check "Task3" (result3 == "https://example.com\n")

      callProcess (folder </> "task4") []
      result4 <- readFile "headings.txt"
      check "Task4" (result4 == "First\nSecond\n")

      withFile "headings.txt" WriteMode $ \h -> do
        hSetEncoding h utf8
        hPutStr h "Привет\n"

      callProcess (folder </> "task5") []
      cp866 <- mkTextEncoding "CP866"
      result5 <- withFile "headings_cp866.txt" ReadMode $ \h -> do
        hSetEncoding h cp866
        hGetContents' h
      check "Task5" (result5 == "Привет\n"))