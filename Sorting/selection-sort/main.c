#include <limits.h>
#include <stdio.h>

/**
 * Selection Sort repeatedly finds the smallest element in the unsorted part
 * of the array and swaps it to the front of that part.
 *
 * It performs at most n - 1 swaps, but is not stable and does not finish
 * early on sorted input.
 *
 * @param arr  The array of integers to sort (sorted in place)
 * @param size The number of elements in the array
 *
 * Best Case:    O(n^2)
 * Worst Case:   O(n^2)
 * Average Case: O(n^2)
 * Space Complexity: O(1)
 */

void selectionSort(int arr[], int size) {
    for (int i = 0; i < size - 1; i++) {
        int min = i;

        for (int j = i + 1; j < size; j++) {
            if (arr[j] < arr[min]) min = j;
        }

        if (min != i) {
            int temp = arr[i];
            arr[i] = arr[min];
            arr[min] = temp;
        }
    }
}

void printArray(const int arr[], int size) {
    printf("[");
    for (int i = 0; i < size; i++) {
        printf("%d", arr[i]);
        if (i < size - 1) printf(", ");
    }
    printf("]\n");
}

int main(void) {
    // 1. EMPTY ARRAY
    printf("Empty array tests:\n");
    selectionSort(NULL, 0);
    printArray(NULL, 0);

    // 2. SINGLE ELEMENT
    int t2[] = {999999999};
    printf("\nSingle element tests:\n");
    selectionSort(t2, 1);
    printArray(t2, 1);

    // 3. TWO ELEMENTS
    int t3[] = {20, 10};
    printf("\nTwo elements tests:\n");
    selectionSort(t3, 2);
    printArray(t3, 2);

    // 4. ALREADY SORTED
    int t4[] = {1, 2, 3, 4, 5, 6, 7};
    printf("\nAlready sorted tests:\n");
    selectionSort(t4, 7);
    printArray(t4, 7);

    // 5. REVERSE SORTED
    int t5[] = {7, 6, 5, 4, 3, 2, 1};
    printf("\nReverse sorted tests:\n");
    selectionSort(t5, 7);
    printArray(t5, 7);

    // 6. RANDOM VALUES
    int t6[] = {64, 34, 25, 12, 22, 11, 90};
    printf("\nRandom values tests:\n");
    selectionSort(t6, 7);
    printArray(t6, 7);

    // 7. DUPLICATES
    int t7[] = {5, 1, 5, 3, 5, 2, 5};
    printf("\nDuplicate values tests:\n");
    selectionSort(t7, 7);
    printArray(t7, 7);

    // 8. ALL SAME VALUES
    int t8[] = {7, 7, 7, 7, 7};
    printf("\nAll same values tests:\n");
    selectionSort(t8, 5);
    printArray(t8, 5);

    // 9. NEGATIVE VALUES
    int t9[] = {-5, -1, -10, -3, -2};
    printf("\nNegative values tests:\n");
    selectionSort(t9, 5);
    printArray(t9, 5);

    // 10. MIXED POSITIVE AND NEGATIVE
    int t10[] = {3, -1, 4, -5, 0, 2};
    printf("\nMixed values tests:\n");
    selectionSort(t10, 6);
    printArray(t10, 6);

    // 11. LARGE INTEGERS
    int t11[] = {INT_MIN, INT_MAX, 0, 1000000000, -1000000000};
    printf("\nLarge integer tests:\n");
    selectionSort(t11, 5);
    printArray(t11, 5);

    // 12. MANY DUPLICATES
    int t12[] = {4, 2, 4, 1, 4, 3, 4, 0, 4};
    printf("\nMany duplicates tests:\n");
    selectionSort(t12, 9);
    printArray(t12, 9);

    // 13. MIXED ORDER
    int t13[] = {100, 1, 50, 2, 75, 3, 25};
    printf("\nMixed order tests:\n");
    selectionSort(t13, 7);
    printArray(t13, 7);

    return 0;
}