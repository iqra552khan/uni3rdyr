-- 1. Palindrome 

--takes a list and checks if its a palindrome
isPalindrome :: Eq a => [a] -> Bool -- here Eq must be used if you plan to use equality comparator
isPalindrome x =
    if (reverse x) == x
        then True
        else False



-- 2. Shortest List
shortest :: [[a]] -> [a]
-- base case
shortest [x] = x
-- recursion
shortest (x:xs) =
            if length x < length (shortest xs)
                then x
                else shortest xs









--GPT practice because i didnt get lab exercises in first try

-- 1. find longest in list using rescursion
longest :: [[a]] -> [a]

--base case (only one item in list, it must be the shortest)
longest [x] = x

--recursive case
longest(x:xs) =
                if length x > length (longest xs)
                    then x
                    else longest xs


    
-- 2. count how many numbers are positive
countPositive :: [Int] -> Int

--Base Case - an empty list contains no positive numbers
countPositive [] = 0

-- recursion
countPositive(x:xe) = 
            if x > 0 
                then 1 + countPositive xe
                else countPositive xe


-- 3. sum all the numbers in a list
sumAll :: [Int] -> Int

-- Base Case
sumAll [ ] = 0

-- recursion
sumAll(x:xe) = 
        x + sumAll xe


-- 4. doubling a list 2 ways, using list comp or recursion
doubleListComp :: [Int] -> [Int]
doubleListComp newList = [x * 2 | x <- newList]


doubleListRecursion :: [Int] -> [Int]

-- Base Case
doubleListRecursion [] = []

-- recursion
doubleListRecursion (x:xs) = 
                    (x*2) : doubleListRecursion xs


        


-- 5. count the negative numbers using recursion
countNeg :: [Int] -> Int

-- base case
countNeg [] = 0

-- recursion
countNeg(x:xs) =
                if x < 0
                    then 1 + countNeg xs
                    else countNeg xs


-- 6. double every number
doubleS :: [Int] -> [Int]
doubleS [] = [] -- base case
doubleS (x:xs) = (x*2) : doubleS xs


-- 7. find the largest number using recursion
largest :: [Int] -> Int
largest [x] = x -- base case
largest(x:xs) = 
                if x > largest xs
                        then x
                        else largest xs


                        
-- 1. count even numbers - yess i did this with no help
countEven :: [Int] -> Int
-- base case
countEven [] = 0
-- recursion
countEven(x:xs) = 
                if x `mod` 2 == 0
                    then 1 + countEven xs
                    else countEven xs

-- 2. keep possitive numbers in list only
keepPositive :: [Int] -> [Int]
keepPositive [] = [] -- base case
keepPositive (x:xs) = 
                    if x > 0
                        then x : keepPositive xs
                        else keepPositive xs


-- 3. reverse a list using recursion
reverseList :: [Int] -> [Int]
reverseList [] = [] -- base case
reverseList (x:xs) = 
                    reverseList xs ++ [x]