#include <climits>
#include <iostream>
#include <utility>
#include <vector>

/**
 * Selection Sort repeatedly finds the smallest element in the unsorted part
 * of the array and swaps it to the front of that part.
 *
 * It performs at most n - 1 swaps, but is not stable and does not finish
 * early on sorted input.
 *
 * @param v The vector of integers to sort
 * @return The sorted vector in ascending order
 *
 * Best Case:    O(n^2)
 * Worst Case:   O(n^2)
 * Average Case: O(n^2)
 * Space Complexity: O(1)
 */

std::vector<int> selectionSort(std::vector<int> v) {
    int n = static_cast<int>(v.size());

    for (int i = 0; i < n - 1; i++) {
        int min = i;

        for (int j = i + 1; j < n; j++) {
            if (v[j] < v[min]) min = j;
        }

        if (min != i) std::swap(v[i], v[min]);
    }

    return v;
}

void printVector(const std::vector<int>& v) {
    std::cout << "[";
    for (std::size_t i = 0; i < v.size(); i++) {
        if (i > 0) std::cout << ", ";
        std::cout << v[i];
    }
    std::cout << "]\n";
}

int main() {
    // 1. EMPTY ARRAY
    std::cout << "Empty array tests:\n";
    printVector(selectionSort({}));

    // 2. SINGLE ELEMENT
    std::cout << "\nSingle element tests:\n";
    printVector(selectionSort({999999999}));

    // 3. TWO ELEMENTS
    std::cout << "\nTwo elements tests:\n";
    printVector(selectionSort({20, 10}));

    // 4. ALREADY SORTED
    std::cout << "\nAlready sorted tests:\n";
    printVector(selectionSort({1, 2, 3, 4, 5, 6, 7}));

    // 5. REVERSE SORTED
    std::cout << "\nReverse sorted tests:\n";
    printVector(selectionSort({7, 6, 5, 4, 3, 2, 1}));

    // 6. RANDOM VALUES
    std::cout << "\nRandom values tests:\n";
    printVector(selectionSort({64, 34, 25, 12, 22, 11, 90}));

    // 7. DUPLICATES
    std::cout << "\nDuplicate values tests:\n";
    printVector(selectionSort({5, 1, 5, 3, 5, 2, 5}));

    // 8. ALL SAME VALUES
    std::cout << "\nAll same values tests:\n";
    printVector(selectionSort({7, 7, 7, 7, 7}));

    // 9. NEGATIVE VALUES
    std::cout << "\nNegative values tests:\n";
    printVector(selectionSort({-5, -1, -10, -3, -2}));

    // 10. MIXED POSITIVE AND NEGATIVE
    std::cout << "\nMixed values tests:\n";
    printVector(selectionSort({3, -1, 4, -5, 0, 2}));

    // 11. LARGE INTEGERS
    std::cout << "\nLarge integer tests:\n";
    printVector(selectionSort({INT_MIN, INT_MAX, 0, 1000000000, -1000000000}));

    // 12. MANY DUPLICATES
    std::cout << "\nMany duplicates tests:\n";
    printVector(selectionSort({4, 2, 4, 1, 4, 3, 4, 0, 4}));

    // 13. MIXED ORDER
    std::cout << "\nMixed order tests:\n";
    printVector(selectionSort({100, 1, 50, 2, 75, 3, 25}));

    return 0;
}