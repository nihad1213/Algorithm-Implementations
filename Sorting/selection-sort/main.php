<?php

declare(strict_types=1);

/**
 * Selection Sort repeatedly finds the smallest element in the unsorted part
 * of the array and swaps it to the front of that part.
 *
 * It performs at most n - 1 swaps, but is not stable and does not finish
 * early on sorted input.
 *
 * @param array $arr The array to sort
 *
 * @return array The sorted array
 *
 * Best Case:    O(n^2)
 * Worst Case:   O(n^2)
 * Average Case: O(n^2)
 * Space Complexity: O(1)
 */

function selectionSort(array $arr): array {
    $length = count($arr);

    for ($i = 0; $i < $length - 1; $i++) {
        $min = $i;

        for ($j = $i + 1; $j < $length; $j++) {
            if ($arr[$j] < $arr[$min]) {
                $min = $j;
            }
        }

        if ($min !== $i) {
            [$arr[$i], $arr[$min]] = [$arr[$min], $arr[$i]];
        }
    }

    return $arr;
}

// 1. EMPTY ARRAY
echo "Empty array tests:\n";
print_r(selectionSort([]));

// 2. SINGLE ELEMENT
echo "\nSingle element tests:\n";
print_r(selectionSort([999999999]));

// 3. TWO ELEMENTS
echo "\nTwo elements tests:\n";
print_r(selectionSort([20, 10]));

// 4. ALREADY SORTED
echo "\nAlready sorted tests:\n";
print_r(selectionSort([1, 2, 3, 4, 5, 6, 7]));

// 5. REVERSE SORTED
echo "\nReverse sorted tests:\n";
print_r(selectionSort([7, 6, 5, 4, 3, 2, 1]));

// 6. RANDOM VALUES
echo "\nRandom values tests:\n";
print_r(selectionSort([64, 34, 25, 12, 22, 11, 90]));

// 7. DUPLICATES
echo "\nDuplicate values tests:\n";
print_r(selectionSort([5, 1, 5, 3, 5, 2, 5]));

// 8. ALL SAME VALUES
echo "\nAll same values tests:\n";
print_r(selectionSort([7, 7, 7, 7, 7]));

// 9. NEGATIVE VALUES
echo "\nNegative values tests:\n";
print_r(selectionSort([-5, -1, -10, -3, -2]));

// 10. MIXED POSITIVE AND NEGATIVE
echo "\nMixed values tests:\n";
print_r(selectionSort([3, -1, 4, -5, 0, 2]));

// 11. LARGE INTEGERS
echo "\nLarge integer tests:\n";
print_r(selectionSort([-2147483648, 2147483647, 0, 1000000000, -1000000000]));

// 12. MANY DUPLICATES
echo "\nMany duplicates tests:\n";
print_r(selectionSort([4, 2, 4, 1, 4, 3, 4, 0, 4]));

// 13. FLOATING POINT NUMBERS
echo "\nFloating point tests:\n";
print_r(selectionSort([3.14, 1.41, 2.71, 0.57]));

// 14. MIXED ORDER
echo "\nMixed order tests:\n";
print_r(selectionSort([100, 1, 50, 2, 75, 3, 25]));