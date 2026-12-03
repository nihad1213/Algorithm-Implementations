#!/usr/bin/env perl

use strict;
use warnings;
use Data::Dumper;

# Selection Sort repeatedly finds the smallest element in the unsorted part
# of the array and swaps it to the front of that part.
#
# It performs at most n - 1 swaps, but is not stable and does not finish
# early on sorted input.
#
# arr - reference to the array to sort (sorted in place)
# returns the same array reference, sorted
#
# Best Case:    O(n^2)
# Worst Case:   O(n^2)
# Average Case: O(n^2)
# Space Complexity: O(1)

sub selection_sort {
    my ($arr) = @_;
    my $n = scalar @$arr;

    for (my $i = 0; $i < $n - 1; $i++) {
        my $min = $i;

        for (my $j = $i + 1; $j < $n; $j++) {
            $min = $j if $arr->[$j] < $arr->[$min];
        }

        if ($min != $i) {
            ($arr->[$i], $arr->[$min]) = ($arr->[$min], $arr->[$i]);
        }
    }

    return $arr;
}

# 1. EMPTY ARRAY
print "Empty array tests:\n";
print Dumper(selection_sort([]));

# 2. SINGLE ELEMENT
print "\nSingle element tests:\n";
print Dumper(selection_sort([999999999]));

# 3. TWO ELEMENTS
print "\nTwo elements tests:\n";
print Dumper(selection_sort([20, 10]));

# 4. ALREADY SORTED
print "\nAlready sorted tests:\n";
print Dumper(selection_sort([1, 2, 3, 4, 5, 6, 7]));

# 5. REVERSE SORTED
print "\nReverse sorted tests:\n";
print Dumper(selection_sort([7, 6, 5, 4, 3, 2, 1]));

# 6. RANDOM VALUES
print "\nRandom values tests:\n";
print Dumper(selection_sort([64, 34, 25, 12, 22, 11, 90]));

# 7. DUPLICATES
print "\nDuplicate values tests:\n";
print Dumper(selection_sort([5, 1, 5, 3, 5, 2, 5]));

# 8. ALL SAME VALUES
print "\nAll same values tests:\n";
print Dumper(selection_sort([7, 7, 7, 7, 7]));

# 9. NEGATIVE VALUES
print "\nNegative values tests:\n";
print Dumper(selection_sort([-5, -1, -10, -3, -2]));

# 10. MIXED POSITIVE AND NEGATIVE
print "\nMixed values tests:\n";
print Dumper(selection_sort([3, -1, 4, -5, 0, 2]));

# 11. LARGE INTEGERS
print "\nLarge integer tests:\n";
print Dumper(selection_sort([-2147483648, 2147483647, 0, 1000000000, -1000000000]));

# 12. MANY DUPLICATES
print "\nMany duplicates tests:\n";
print Dumper(selection_sort([4, 2, 4, 1, 4, 3, 4, 0, 4]));

# 13. MIXED ORDER
print "\nMixed order tests:\n";
print Dumper(selection_sort([100, 1, 50, 2, 75, 3, 25]));