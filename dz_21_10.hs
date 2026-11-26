import Data.List (sort)


f1 :: Eq a => [a] -> Bool
f1 (x:xs) = all (== x) xs
f1 (_) = False


f2 n = take n [(x, y, z) | z <- [1..], y <- [1..z], x <- [1..y], x^2 + y^2 == z^2]

f3 = [(x, y, z) | z <- [5..], y <- [1..z], x <- [1..y], x*x + y*y == z*z, gcd x y == 1]

f4 = take 3 [x | x <- [1..], x == sum [d | d <- [1..(x `div` 2)], x `mod` d == 0]]

f5 n = take n [(x, d - x) | d <- [0..], x <- [0..d]]

dist (x1, y1)(x2, y2) = sqrt((x2 - x1)^2 + (y2 - y1)^2)

f6 points = minimum [dist p1 p2 | p1:xs <- tails points, p2 <- xs]
  where tails [] = []
        tails (x:xs) = (x:xs) : tails xs


-------------2-------------

f21 :: [Int] -> Int
f21 [] = 1
f21 xs = head [x | x <- [1..], x `notElem` xs]


f22 ::  Ord a => [a] -> [a] -> [a]
f22 [] ys = ys
f22 xs [] = xs
f22 (x:xs) (y:ys) = if x <= y then x : f22 xs (y:ys) else y : f22 (x:xs) ys


-- f23 e [] k = k
-- f23 e (x:xs) k = if e == x then f12 e xs (k+1) else f12 e xs k

f23 e xs = foldr (\x k -> if e == x then (k+1) else k) 0 xs

f24 xs = check xs
  where
    half = (length xs) `div` 2
    check [] = Nothing
    check (x:xs)
      | f23 x xs > half = Just x
      | otherwise = check xs
