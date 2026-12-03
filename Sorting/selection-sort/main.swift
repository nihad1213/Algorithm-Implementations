/**
 Selection Sort repeatedly finds the smallest element in the unsorted part
 of the array and swaps it to the front of that part.

 It performs at most n - 1 swaps, but is not stable and does not finish
 early on sorted input.

 ## Parameters
 - arr: The array of integers to sort

 ## Returns
 - A sorted array in ascending order

 ## Complexity
 - Best Case:    O(n^2)
 - Worst Case:   O(n^2)
 - Average Case: O(n^2)
 - Space Complexity: O(1)
 */

func selectionSort(_ arr: [Int]) -> [Int] {
    var arr = arr
    let n = arr.count

    if n <= 1 { return arr }

    for i in 0..<n - 1 {
        var minIndex = i

        for j in (i + 1)..<n {
            if arr[j] < arr[minIndex] {
                minIndex = j
            }
        }

        if minIndex != i {
            arr.swapAt(i, minIndex)
        }
    }

    return arr
}

// MARK: - TEST CASES

// 1. EMPTY ARRAY
print("Empty array tests:")
print(selectionSort([]))

// 2. SINGLE ELEMENT
print("\nSingle element tests:")
print(selectionSort([999999999]))

// 3. TWO ELEMENTS
print("\nTwo elements tests:")
print(selectionSort([20, 10]))

// 4. ALREADY SORTED
print("\nAlready sorted tests:")
print(selectionSort([1, 2, 3, 4, 5, 6, 7]))

// 5. REVERSE SORTED
print("\nReverse sorted tests:")
print(selectionSort([7, 6, 5, 4, 3, 2, 1]))

// 6. RANDOM VALUES
print("\nRandom values tests:")
print(selectionSort([64, 34, 25, 12, 22, 11, 90]))

// 7. DUPLICATES
print("\nDuplicate values tests:")
print(selectionSort([5, 1, 5, 3, 5, 2, 5]))

// 8. ALL SAME VALUES
print("\nAll same values tests:")
print(selectionSort([7, 7, 7, 7, 7]))

// 9. NEGATIVE VALUES
print("\nNegative values tests:")
print(selectionSort([-5, -1, -10, -3, -2]))

// 10. MIXED POSITIVE AND NEGATIVE
print("\nMixed values tests:")
print(selectionSort([3, -1, 4, -5, 0, 2]))

// 11. LARGE INTEGERS
print("\nLarge integer tests:")
print(selectionSort([Int.min, Int.max, 0, 1000000000, -1000000000]))

// 12. MANY DUPLICATES
print("\nMany duplicates tests:")
print(selectionSort([4, 2, 4, 1, 4, 3, 4, 0, 4]))

// 13. MIXED ORDER
print("\nMixed order tests:")
print(selectionSort([100, 1, 50, 2, 75, 3, 25]))