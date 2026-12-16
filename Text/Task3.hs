import Text.Regex.Posix ((=~))
import qualified Data.ByteString.Char8 as B

main :: IO ()
main = do
  html <- B.readFile "L1.html"
  let regex = "<a[[:space:]]+href=\"(https://[^\"]+)\""
  let matches = html =~ regex :: [[B.ByteString]]
  let urls = [url | [_, url] <- matches]
  B.writeFile "urls.txt" (B.unlines urls)