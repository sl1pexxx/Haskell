import Person

main :: IO ()
main = do
  writeFile "person2.txt" (unlines ["name = " ++ show (name p1), "age = " ++ show (age p1), "weight = " ++ show (weight p1)])
  text <- readFile "person2.txt"
  let rows = lines text
  let p2 = Person {name = read (getValue "name" rows), age = read (getValue "age" rows), weight = read (getValue "weight" rows)}
  print p2