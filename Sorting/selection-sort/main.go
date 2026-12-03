package main

import "fmt"

/**
 * Selection Sort repeatedly finds the smallest element in the unsorted part
 * of the array and swaps it to the front of that part.
 *
 * It performs at most n - 1 swaps, but is not stable and does not finish
 * early on sorted input.
 *
 * param []int arr The slice of integers to sort (sorted in place)
 *
 * return []int The sorted slice in ascending order
 *
 * Best Case:    O(n^2)
 * Worst Case:   O(n^2)
 * Average Case: O(n^2)
 * Space Complexity: O(1)
 */

func selectionSort(arr []int) []int {
	n := len(arr)

	for i := 0; i < n-1; i++ {
		min := i

		for j := i + 1; j < n; j++ {
			if arr[j] < arr[min] {
				min = j
			}
		}

		if min != i {
			arr[i], arr[min] = arr[min], arr[i]
		}
	}

	return arr
}

func main() {
	// 1. EMPTY ARRAY
	fmt.Println("Empty array tests:")
	fmt.Println(selectionSort([]int{}))

	// 2. SINGLE ELEMENT
	fmt.Println("\nSingle element tests:")
	fmt.Println(selectionSort([]int{999999999}))

	// 3. TWO ELEMENTS
	fmt.Println("\nTwo elements tests:")
	fmt.Println(selectionSort([]int{20, 10}))

	// 4. ALREADY SORTED
	fmt.Println("\nAlready sorted tests:")
	fmt.Println(selectionSort([]int{1, 2, 3, 4, 5, 6, 7}))

	// 5. REVERSE SORTED
	fmt.Println("\nReverse sorted tests:")
	fmt.Println(selectionSort([]int{7, 6, 5, 4, 3, 2, 1}))

	// 6. RANDOM VALUES
	fmt.Println("\nRandom values tests:")
	fmt.Println(selectionSort([]int{64, 34, 25, 12, 22, 11, 90}))

	// 7. DUPLICATES
	fmt.Println("\nDuplicate values tests:")
	fmt.Println(selectionSort([]int{5, 1, 5, 3, 5, 2, 5}))

	// 8. ALL SAME VALUES
	fmt.Println("\nAll same values tests:")
	fmt.Println(selectionSort([]int{7, 7, 7, 7, 7}))

	// 9. NEGATIVE VALUES
	fmt.Println("\nNegative values tests:")
	fmt.Println(selectionSort([]int{-5, -1, -10, -3, -2}))

	// 10. MIXED POSITIVE AND NEGATIVE
	fmt.Println("\nMixed values tests:")
	fmt.Println(selectionSort([]int{3, -1, 4, -5, 0, 2}))

	// 11. LARGE INTEGERS
	fmt.Println("\nLarge integer tests:")
	fmt.Println(selectionSort([]int{-2147483648, 2147483647, 0, 1000000000, -1000000000}))

	// 12. MANY DUPLICATES
	fmt.Println("\nMany duplicates tests:")
	fmt.Println(selectionSort([]int{4, 2, 4, 1, 4, 3, 4, 0, 4}))

	// 13. MIXED ORDER
	fmt.Println("\nMixed order tests:")
	fmt.Println(selectionSort([]int{100, 1, 50, 2, 75, 3, 25}))
}
