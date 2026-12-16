import Text.Regex.Posix ((=~))
import qualified Data.ByteString.Char8 as B
import qualified Data.Text as T
import qualified Data.Text.Encoding as E

main :: IO ()
main = do
  html <- B.readFile "L1.html"
  let text = B.map (\c -> if c == '\n' || c == '\r' then ' ' else c) html
  let regex = "<[hH]([1-6])>([^<]*)</[hH]([1-6])>"
  let matches = text =~ regex :: [[B.ByteString]]
  let titles = [T.unwords (T.words (E.decodeUtf8 title)) | [_, a, title, b] <- matches, a == b]
  B.writeFile "headings.txt" (E.encodeUtf8 (T.unlines titles))