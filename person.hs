data Person = Person {name :: String, age :: Int, weight :: Double} deriving (Eq, Show, Read)

p1 :: Person
p1 = Person {name = "Vasya", age = 52, weight = 200}

task34 = do
  writeFile "person.txt" (show p1)
  text <- readFile "person.txt"
  let p2 = read text :: Person
  print p2

---Часть 2---

getValue key rows = head [drop 1 value | row <- rows, let (field, value) = break (== '=') row, filter (/= ' ') field == key]

task5 = do
  writeFile "person2.txt" (unlines ["name = " ++ show (name p1), "age = " ++ show (age p1), "weight = " ++ show (weight p1)])
  text <- readFile "person2.txt"
  let rows = lines text
  let p2 = Person {name = read (getValue "name" rows), age = read (getValue "age" rows), weight = read (getValue "weight" rows)}
  print p2

