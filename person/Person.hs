module Person where

data Person = Person {name :: String, age :: Int, weight :: Double} deriving (Eq, Show, Read)

p1 :: Person
p1 = Person {name = "Vasya", age = 52, weight = 200}

getValue key rows = head [drop 1 value | row <- rows, let (field, value) = break (== '=') row, filter (/= ' ') field == key]
