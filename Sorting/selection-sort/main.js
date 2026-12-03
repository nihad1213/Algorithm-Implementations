"use strict";

/**
 * Selection Sort repeatedly finds the smallest element in the unsorted part
 * of the array and swaps it to the front of that part.
 *
 * It performs at most n - 1 swaps, but is not stable and does not finish
 * early on sorted input.
 *
 * param {number[]} arr - the array of numbers to sort (sorted in place)
 * return {number[]} The sorted array in ascending order
 *
 * Best Case:    O(n^2)
 * Worst Case:   O(n^2)
 * Average Case: O(n^2)
 * Space Complexity: O(1)
 */

function selectionSort(arr) {
    const n = arr.length;

    for (let i = 0; i < n - 1; i++) {
        let min = i;

        for (let j = i + 1; j < n; j++) {
            if (arr[j] < arr[min]) min = j;
        }

        if (min !== i) {
            [arr[i], arr[min]] = [arr[min], arr[i]];
        }
    }

    return arr;
}

// 1. EMPTY ARRAY
console.log("Empty array tests:");
console.log(selectionSort([]));

// 2. SINGLE ELEMENT
console.log("\nSingle element tests:");
console.log(selectionSort([999999999]));

// 3. TWO ELEMENTS
console.log("\nTwo elements tests:");
console.log(selectionSort([20, 10]));

// 4. ALREADY SORTED
console.log("\nAlready sorted tests:");
console.log(selectionSort([1, 2, 3, 4, 5, 6, 7]));

// 5. REVERSE SORTED
console.log("\nReverse sorted tests:");
console.log(selectionSort([7, 6, 5, 4, 3, 2, 1]));

// 6. RANDOM VALUES
console.log("\nRandom values tests:");
console.log(selectionSort([64, 34, 25, 12, 22, 11, 90]));

// 7. DUPLICATES
console.log("\nDuplicate values tests:");
console.log(selectionSort([5, 1, 5, 3, 5, 2, 5]));

// 8. ALL SAME VALUES
console.log("\nAll same values tests:");
console.log(selectionSort([7, 7, 7, 7, 7]));

// 9. NEGATIVE VALUES
console.log("\nNegative values tests:");
console.log(selectionSort([-5, -1, -10, -3, -2]));

// 10. MIXED POSITIVE AND NEGATIVE
console.log("\nMixed values tests:");
console.log(selectionSort([3, -1, 4, -5, 0, 2]));

// 11. LARGE INTEGERS
console.log("\nLarge integer tests:");
console.log(selectionSort([Number.MIN_SAFE_INTEGER, Number.MAX_SAFE_INTEGER, 0, 1000000000, -1000000000]));

// 12. MANY DUPLICATES
console.log("\nMany duplicates tests:");
console.log(selectionSort([4, 2, 4, 1, 4, 3, 4, 0, 4]));

// 13. MIXED ORDER
console.log("\nMixed order tests:");
console.log(selectionSort([100, 1, 50, 2, 75, 3, 25]));