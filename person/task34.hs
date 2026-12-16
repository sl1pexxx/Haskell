import Person

main :: IO ()
main = do
  writeFile "person.txt" (show p1)
  text <- readFile "person.txt"
  let p2 = read text :: Person
  print p2