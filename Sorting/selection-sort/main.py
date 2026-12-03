"""
Selection Sort repeatedly finds the smallest element in the unsorted part
of the array and swaps it to the front of that part.

It performs at most n - 1 swaps, but is not stable and does not finish
early on sorted input.

Args:
    arr (list[float]): The list to sort (sorted in place)

Returns:
    list[float]: The sorted list

Best Case:    O(n^2)
Worst Case:   O(n^2)
Average Case: O(n^2)
Space Complexity: O(1)
"""

def selection_sort(arr: list[float]) -> list[float]:
    length = len(arr)

    for i in range(length - 1):
        smallest = i

        for j in range(i + 1, length):
            if arr[j] < arr[smallest]:
                smallest = j

        if smallest != i:
            arr[i], arr[smallest] = arr[smallest], arr[i]

    return arr


# 1. EMPTY ARRAY
print("Empty array tests:")
print(selection_sort([]))

# 2. SINGLE ELEMENT
print("\nSingle element tests:")
print(selection_sort([999999999]))

# 3. TWO ELEMENTS
print("\nTwo elements tests:")
print(selection_sort([20, 10]))

# 4. ALREADY SORTED
print("\nAlready sorted tests:")
print(selection_sort([1, 2, 3, 4, 5, 6, 7]))

# 5. REVERSE SORTED
print("\nReverse sorted tests:")
print(selection_sort([7, 6, 5, 4, 3, 2, 1]))

# 6. RANDOM VALUES
print("\nRandom values tests:")
print(selection_sort([64, 34, 25, 12, 22, 11, 90]))

# 7. DUPLICATES
print("\nDuplicate values tests:")
print(selection_sort([5, 1, 5, 3, 5, 2, 5]))

# 8. ALL SAME VALUES
print("\nAll same values tests:")
print(selection_sort([7, 7, 7, 7, 7]))

# 9. NEGATIVE VALUES
print("\nNegative values tests:")
print(selection_sort([-5, -1, -10, -3, -2]))

# 10. MIXED POSITIVE AND NEGATIVE
print("\nMixed values tests:")
print(selection_sort([3, -1, 4, -5, 0, 2]))

# 11. LARGE INTEGERS
print("\nLarge integer tests:")
print(selection_sort([-2147483648, 2147483647, 0, 1000000000, -1000000000]))

# 12. MANY DUPLICATES
print("\nMany duplicates tests:")
print(selection_sort([4, 2, 4, 1, 4, 3, 4, 0, 4]))

# 13. FLOATING POINT NUMBERS
print("\nFloating point tests:")
print(selection_sort([3.14, 1.41, 2.71, 0.57]))

# 14. MIXED ORDER
print("\nMixed order tests:")
print(selection_sort([100, 1, 50, 2, 75, 3, 25]))