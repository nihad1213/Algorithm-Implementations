# Selection Sort repeatedly finds the smallest element in the unsorted part
# of the array and swaps it to the front of that part.
#
# It performs at most n - 1 swaps, but is not stable and does not finish
# early on sorted input.
#
# arr - the array to sort (sorted in place)
# returns the sorted array
#
# Best Case:    O(n^2)
# Worst Case:   O(n^2)
# Average Case: O(n^2)
# Space Complexity: O(1)

def selection_sort(arr)
    (0...arr.size - 1).each do |i|
        min = i

        (i + 1...arr.size).each do |j|
            min = j if arr[j] < arr[min]
        end

        arr[i], arr[min] = arr[min], arr[i] if min != i
    end

    arr
end

# 1. EMPTY ARRAY
puts "Empty array tests:"
p selection_sort([])

# 2. SINGLE ELEMENT
puts "\nSingle element tests:"
p selection_sort([999999999])

# 3. TWO ELEMENTS
puts "\nTwo elements tests:"
p selection_sort([20, 10])

# 4. ALREADY SORTED
puts "\nAlready sorted tests:"
p selection_sort([1, 2, 3, 4, 5, 6, 7])

# 5. REVERSE SORTED
puts "\nReverse sorted tests:"
p selection_sort([7, 6, 5, 4, 3, 2, 1])

# 6. RANDOM VALUES
puts "\nRandom values tests:"
p selection_sort([64, 34, 25, 12, 22, 11, 90])

# 7. DUPLICATES
puts "\nDuplicate values tests:"
p selection_sort([5, 1, 5, 3, 5, 2, 5])

# 8. ALL SAME VALUES
puts "\nAll same values tests:"
p selection_sort([7, 7, 7, 7, 7])

# 9. NEGATIVE VALUES
puts "\nNegative values tests:"
p selection_sort([-5, -1, -10, -3, -2])

# 10. MIXED POSITIVE AND NEGATIVE
puts "\nMixed values tests:"
p selection_sort([3, -1, 4, -5, 0, 2])

# 11. LARGE INTEGERS
puts "\nLarge integer tests:"
p selection_sort([-2147483648, 2147483647, 0, 1000000000, -1000000000])

# 12. MANY DUPLICATES
puts "\nMany duplicates tests:"
p selection_sort([4, 2, 4, 1, 4, 3, 4, 0, 4])

# 13. FLOATING POINT NUMBERS
puts "\nFloating point tests:"
p selection_sort([3.14, 1.41, 2.71, 0.57])

# 14. MIXED ORDER
puts "\nMixed order tests:"
p selection_sort([100, 1, 50, 2, 75, 3, 25])