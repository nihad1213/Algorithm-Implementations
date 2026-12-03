--[[
Selection Sort repeatedly finds the smallest element in the unsorted part
of the array and swaps it to the front of that part.

It performs at most n - 1 swaps, but is not stable and does not finish
early on sorted input.

@param arr table The array to sort (sorted in place)
@return table The sorted array

Best Case:    O(n^2)
Worst Case:   O(n^2)
Average Case: O(n^2)
Space Complexity: O(1)
]]

local function selection_sort(arr)
    local n = #arr

    for i = 1, n - 1 do
        local min = i

        for j = i + 1, n do
            if arr[j] < arr[min] then
                min = j
            end
        end

        if min ~= i then
            arr[i], arr[min] = arr[min], arr[i]
        end
    end

    return arr
end

local function print_array(arr)
    print("[" .. table.concat(arr, ", ") .. "]")
end

-- 1. EMPTY ARRAY
print("Empty array tests:")
print_array(selection_sort({}))

-- 2. SINGLE ELEMENT
print("\nSingle element tests:")
print_array(selection_sort({999999999}))

-- 3. TWO ELEMENTS
print("\nTwo elements tests:")
print_array(selection_sort({20, 10}))

-- 4. ALREADY SORTED
print("\nAlready sorted tests:")
print_array(selection_sort({1, 2, 3, 4, 5, 6, 7}))

-- 5. REVERSE SORTED
print("\nReverse sorted tests:")
print_array(selection_sort({7, 6, 5, 4, 3, 2, 1}))

-- 6. RANDOM VALUES
print("\nRandom values tests:")
print_array(selection_sort({64, 34, 25, 12, 22, 11, 90}))

-- 7. DUPLICATES
print("\nDuplicate values tests:")
print_array(selection_sort({5, 1, 5, 3, 5, 2, 5}))

-- 8. ALL SAME VALUES
print("\nAll same values tests:")
print_array(selection_sort({7, 7, 7, 7, 7}))

-- 9. NEGATIVE VALUES
print("\nNegative values tests:")
print_array(selection_sort({-5, -1, -10, -3, -2}))

-- 10. MIXED POSITIVE AND NEGATIVE
print("\nMixed values tests:")
print_array(selection_sort({3, -1, 4, -5, 0, 2}))

-- 11. LARGE INTEGERS
print("\nLarge integer tests:")
print_array(selection_sort({-2147483648, 2147483647, 0, 1000000000, -1000000000}))

-- 12. MANY DUPLICATES
print("\nMany duplicates tests:")
print_array(selection_sort({4, 2, 4, 1, 4, 3, 4, 0, 4}))

-- 13. FLOATING POINT NUMBERS
print("\nFloating point tests:")
print_array(selection_sort({3.14, 1.41, 2.71, 0.57}))

-- 14. MIXED ORDER
print("\nMixed order tests:")
print_array(selection_sort({100, 1, 50, 2, 75, 3, 25}))