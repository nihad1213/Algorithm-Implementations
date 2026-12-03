/// Selection Sort repeatedly finds the smallest element in the unsorted part
/// of the array and swaps it to the front of that part.
///
/// It performs at most n - 1 swaps, but is not stable and does not finish
/// early on sorted input.
///
/// # Arguments
///
/// * `arr` - The slice of integers to sort (sorted in place)
///
/// # Complexity
///
/// - Best Case:    O(n^2)
/// - Worst Case:   O(n^2)
/// - Average Case: O(n^2)
/// - Space Complexity: O(1)
fn selection_sort(arr: &mut [i32]) {
    let n = arr.len();

    for i in 0..n.saturating_sub(1) {
        let mut min = i;

        for j in (i + 1)..n {
            if arr[j] < arr[min] {
                min = j;
            }
        }

        if min != i {
            arr.swap(i, min);
        }
    }
}

fn main() {
    // 1. EMPTY ARRAY
    let mut t1: [i32; 0] = [];
    println!("Empty array tests:");
    selection_sort(&mut t1);
    println!("{:?}", t1);

    // 2. SINGLE ELEMENT
    let mut t2: [i32; 1] = [999999999];
    println!("\nSingle element tests:");
    selection_sort(&mut t2);
    println!("{:?}", t2);

    // 3. TWO ELEMENTS
    let mut t3: [i32; 2] = [20, 10];
    println!("\nTwo elements tests:");
    selection_sort(&mut t3);
    println!("{:?}", t3);

    // 4. ALREADY SORTED
    let mut t4: [i32; 7] = [1, 2, 3, 4, 5, 6, 7];
    println!("\nAlready sorted tests:");
    selection_sort(&mut t4);
    println!("{:?}", t4);

    // 5. REVERSE SORTED
    let mut t5: [i32; 7] = [7, 6, 5, 4, 3, 2, 1];
    println!("\nReverse sorted tests:");
    selection_sort(&mut t5);
    println!("{:?}", t5);

    // 6. RANDOM VALUES
    let mut t6: [i32; 7] = [64, 34, 25, 12, 22, 11, 90];
    println!("\nRandom values tests:");
    selection_sort(&mut t6);
    println!("{:?}", t6);

    // 7. DUPLICATES
    let mut t7: [i32; 7] = [5, 1, 5, 3, 5, 2, 5];
    println!("\nDuplicate values tests:");
    selection_sort(&mut t7);
    println!("{:?}", t7);

    // 8. ALL SAME VALUES
    let mut t8: [i32; 5] = [7, 7, 7, 7, 7];
    println!("\nAll same values tests:");
    selection_sort(&mut t8);
    println!("{:?}", t8);

    // 9. NEGATIVE VALUES
    let mut t9: [i32; 5] = [-5, -1, -10, -3, -2];
    println!("\nNegative values tests:");
    selection_sort(&mut t9);
    println!("{:?}", t9);

    // 10. MIXED POSITIVE AND NEGATIVE
    let mut t10: [i32; 6] = [3, -1, 4, -5, 0, 2];
    println!("\nMixed values tests:");
    selection_sort(&mut t10);
    println!("{:?}", t10);

    // 11. LARGE INTEGERS
    let mut t11: [i32; 5] = [i32::MIN, i32::MAX, 0, 1000000000, -1000000000];
    println!("\nLarge integer tests:");
    selection_sort(&mut t11);
    println!("{:?}", t11);

    // 12. MANY DUPLICATES
    let mut t12: [i32; 9] = [4, 2, 4, 1, 4, 3, 4, 0, 4];
    println!("\nMany duplicates tests:");
    selection_sort(&mut t12);
    println!("{:?}", t12);

    // 13. MIXED ORDER
    let mut t13: [i32; 7] = [100, 1, 50, 2, 75, 3, 25];
    println!("\nMixed order tests:");
    selection_sort(&mut t13);
    println!("{:?}", t13);
}