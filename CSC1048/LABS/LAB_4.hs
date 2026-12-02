-- 1. append 2 lists
myAppend :: [a] -> [a] -> [a]
-- base case
myAppend [] list2 = list2
-- recursion
myAppend(x:xs) list2 = x : myAppend xs list2

-- 2. extract the first element of a list
myHead :: [a] -> a
-- base case
myHead [x] = x
--recursion
myHead(x:_) = [x] !! 0

-- 3. myLast :: [a] -> a
-- base case
myLast [] = error "empty list"
--recursion
myLast(_:x) = x !! (length x - 1)

-- 4. myTail
myTail :: [a] -> [a]
-- base case
myTail [] = error "Empty list"
-- recursion
myTail(_:x) = [x] !! (length [x] - 1)

-- 5. myInit, return all elements of a list except last one
myInit :: [a] -> [a]
-- base case
myInit [] = error "Empty list"
-- recursion
myInit(x:_) = take (length [x] - 2) [x]