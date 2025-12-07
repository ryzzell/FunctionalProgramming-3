module Main where

-- Імпорт для налаштування кодування
import System.IO (hSetEncoding, stdout, utf8)

-- ==========================================
-- Завдання 1. Незмінне оновлення елементів списку [cite: 928-931]
-- Функція: updateAt
-- Опис: Повертає новий список, де елемент на вказаній позиції замінено.
-- Вхідний список не змінюється (immutability).
-- Якщо індекс поза межами, повертає оригінал.
-- ==========================================
updateAt :: Int -> a -> [a] -> [a]
updateAt n newVal xs
    | n < 0 || n >= length xs = xs  -- Якщо індекс некоректний, повертаємо старий список
    | otherwise = take n xs ++ [newVal] ++ drop (n + 1) xs

-- ==========================================
-- Завдання 4. Створення оновленої копії запису [cite: 955-959]
-- Тип даних: Person
-- Функція: incrementAge
-- Опис: Створює новий запис Person зі збільшеним віком.
-- Використовує синтаксис оновлення записів (Record syntax), що створює копію.
-- ==========================================
data Person = Person { name :: String, age :: Int } deriving Show

incrementAge :: Person -> Person
incrementAge p = p { age = age p + 1 }

-- ==========================================
-- Завдання 6. Видалення елемента з незмінного списку [cite: 974-977]
-- Функція: removeAt
-- Опис: Повертає новий список без елемента за вказаним індексом.
-- Використовує take і drop для створення нового списку без "мутації" старого.
-- ==========================================
removeAt :: Int -> [a] -> [a]
removeAt n xs
    | n < 0 || n >= length xs = xs
    | otherwise = take n xs ++ drop (n + 1) xs

-- ==========================================
-- Головна функція (Main)
-- ==========================================
main :: IO ()
main = do
    hSetEncoding stdout utf8
    
    putStrLn "--- Task 1 (Haskell): updateAt ---"
    let list1 = [10, 20, 30]
    print (updateAt 1 99 list1)     -- Expected: [10, 99, 30]
    print (updateAt 5 7 list1)      -- Expected: [10, 20, 30] (index out of bounds)
    putStrLn $ "Original list remains: " ++ show list1

    putStrLn "\n--- Task 4 (Haskell): incrementAge ---"
    let p1 = Person "Anna" 25
    let p2 = incrementAge p1
    print p2                        -- Expected: Person {name = "Anna", age = 26}
    putStrLn $ "Original person remains: " ++ show p1

    putStrLn "\n--- Task 6 (Haskell): removeAt ---"
    let list2 = [10, 20, 30]
    print (removeAt 1 list2)        -- Expected: [10, 30]
    print (removeAt 5 list2)        -- Expected: [10, 20, 30]
    putStrLn $ "Original list remains: " ++ show list2