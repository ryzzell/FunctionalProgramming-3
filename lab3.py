# ==========================================
# Завдання 2. Незмінне оновлення словника [cite: 936-940]
# Функція: update_dict
# Опис: Створює копію словника, оновлює її та повертає.
# Оригінальний словник залишається без змін.
# ==========================================
def update_dict(original: dict, key, value) -> dict:
    new_dict = original.copy()  # Явне створення копії
    new_dict[key] = value
    return new_dict

# ==========================================
# Завдання 3. Незмінне додавання до кортежу [cite: 948-950]
# Функція: append_tuple
# Опис: Кортежі (tuple) в Python є незмінними (immutable).
# Операція додавання створює новий кортеж.
# ==========================================
def append_tuple(tpl: tuple, item) -> tuple:
    # (item,) створює кортеж з одного елемента для конкатенації
    return tpl + (item,)

# ==========================================
# Завдання 5. Імітація push для списку з незмінністю [cite: 964-967]
# Функція: push
# Опис: Додає елемент на початок списку (стек), не змінюючи оригінальний список.
# В Python списки змінювані (mutable), тому ми використовуємо конкатенацію
# для створення нового списку.
# ==========================================
def push(stack: list, item) -> list:
    return [item] + stack

# ==========================================
# Головна функція для перевірки
# ==========================================
if __name__ == "__main__":
    print("--- Task 2 (Python): update_dict ---")
    d1 = {'a': 1, 'b': 2}
    d2 = update_dict(d1, 'b', 99)
    print(f"Original d1: {d1}")     # Expected: {'a': 1, 'b': 2}
    print(f"New d2:      {d2}")     # Expected: {'a': 1, 'b': 99}

    print("\n--- Task 3 (Python): append_tuple ---")
    t1 = (1, 2, 3)
    t2 = append_tuple(t1, 4)
    print(f"Original t1: {t1}")     # Expected: (1, 2, 3)
    print(f"New t2:      {t2}")     # Expected: (1, 2, 3, 4)

    print("\n--- Task 5 (Python): push (immutable style) ---")
    s1 = [3, 2, 1]
    s2 = push(s1, 4)
    print(f"Original s1: {s1}")     # Expected: [3, 2, 1]
    print(f"New s2:      {s2}")     # Expected: [4, 3, 2, 1]