-- 1. palindrome 
isPalindrome :: Eq a => [a] -> Bool 
-- base case 
isPalindrome [x] = True
--recursion
isPalindrome x =
            if reverse x == x
                then True
                else False

-- 2. shortest list
