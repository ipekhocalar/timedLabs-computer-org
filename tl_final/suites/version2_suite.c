#include "fakemalloc.h"
#include "test_utils.h"
#include <check.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

START_TEST(test_delete_at_end_null_arguments)
{
    // Testing delete_at_end when list is null
    ck_assert_msg(delete_at_end(NULL) == FAILURE, "delete_at_end should return FAILURE when list is NULL");
}
END_TEST

START_TEST(test_delete_at_end_empty)
{
    // Creating lists
    LinkedList *actual = _create_list();
    LinkedList *expected = _create_list();

    // Testing delete_at_end when list is empty
    ck_assert_msg(delete_at_end(actual) == FAILURE, "delete_at_end should return FAILURE when list is empty");
    _compare_lists(expected, actual, "delete_at_end should not alter the list: ");

    // Freeing lists
    _free_list(actual);
    _free_list(expected);
}
END_TEST

START_TEST(test_delete_at_end_one_element)
{
    // Creating lists
    LinkedList *expected = _create_list();
    LinkedList *actual = _create_list();

    _insert_at_start(expected, 1);
    _insert_at_start(actual, 1);

    // Testing delete_at_end with one element
    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);

    _compare_lists(expected, actual, "delete_at_end: ");

    // Freeing lists
    _free_list(expected);
    _free_list(actual);
}
END_TEST

START_TEST(test_delete_at_end_multiple_elements)
{
    // Creating lists
    LinkedList *expected = _create_list();
    LinkedList *actual = _create_list();
    int values[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9};

    _insert_multiple(actual, values, 10);
    _insert_multiple(expected, values, 9);

    // Testing delete_at_end with multiple elements
    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");

    _compare_lists(expected, actual, "delete_at_end: ");

    // Freeing lists
    _free_list(expected);
    _free_list(actual);
}
END_TEST

START_TEST(test_delete_at_end_multiple_times)
{
    // Creating lists
    LinkedList *expected = _create_list();
    LinkedList *actual = _create_list();
    int values[] = {0, 1, 2, 3, 4};

    _insert_multiple(actual, values, 5);
    _insert_multiple(expected, values, 5);

    // Testing multiple delete_at_end each returns SUCCESS and lists are the same
    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "delete_at_end: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "delete_at_end: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "delete_at_end: ");

    // Freeing lists
    _free_list(expected);
    _free_list(actual);
}
END_TEST

START_TEST(test_index_of_null_arguments)
{
    // Testing index_of with null list fails
    ck_assert_msg(index_of(NULL, 0) == FAILURE, "index_of should return FAILURE when list is NULL");
}
END_TEST

START_TEST(test_index_of_empty_list)
{
    // Creating lists
    LinkedList *actual = _create_list();
    LinkedList *expected = _create_list();

    // Testing index_of when list is empty
    ck_assert_msg(index_of(actual, 0) == FAILURE, "index_of should return FAILURE when list is empty");
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    // Freeing lists
    _free_list(actual);
    _free_list(expected);
}
END_TEST

START_TEST(test_index_of_one_element)
{
    // Creating lists
    LinkedList *actual = _create_list();
    _insert_at_start(actual, 4);
    LinkedList *expected = _create_list();
    _insert_at_start(expected, 4);

    // Testing index_of with one element
    ck_assert_msg(index_of(actual, 1) == FAILURE, "index_of should return FAILURE when index is out of bounds");
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    int result = index_of(actual, 4);
    ck_assert_msg(result == 0, "index_of expected: 0, but was %d", result);
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    // Freeing lists
    _free_list(actual);
    _free_list(expected);
}
END_TEST

START_TEST(test_index_of_multiple)
{
    // Creating lists
    int values[] = {2, 3, 9, -1, 0};
    LinkedList *actual = _create_list();
    _insert_multiple(actual, values, 5);
    LinkedList *expected = _create_list();
    _insert_multiple(expected, values, 5);

    // Testing multiple index_of each returns correct index and lists are the same
    ck_assert_msg(index_of(actual, 5) == FAILURE, "index_of should return FAILURE when index is out of bounds");
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    int result = index_of(actual, 0);
    ck_assert_msg(result == 4, "index_of expected: 4, but was %d", result);
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    result = index_of(actual, 2);
    ck_assert_msg(result == 0, "index_of expected: 0, but was %d", result);
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    result = index_of(actual, -1);
    ck_assert_msg(result == 3, "index_of expected: 3, but was %d", result);
    _compare_lists(expected, actual, "index_of should not alter the list: ");

    // Freeing lists
    _free_list(actual);
    _free_list(expected);
}
END_TEST

START_TEST(test_coverage)
{
    // Creating lists
    LinkedList *expected = _create_list();
    LinkedList *actual = _create_list();
    int values[] = {-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5};

    _insert_multiple(actual, values, 11);
    _insert_multiple(expected, values, 11);

    // Testing delete_at_end and index_of
    ck_assert_msg(index_of(actual, 6) == FAILURE, "index_of should return FAILURE when index is out of bounds");
    _compare_lists(expected, actual, "coverage test: ");

    int result = index_of(actual, -5);
    ck_assert_msg(result == 0, "index_of expected: 0, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(index_of(actual, -6) == FAILURE, "index_of should return FAILURE when index is out of bounds");
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(delete_at_end(actual) == SUCCESS, "delete_at_end should not return FAILURE with valid list");
    _delete_at_end(expected);
    _compare_lists(expected, actual, "coverage test: ");

    ck_assert_msg(index_of(actual, 0) == FAILURE, "index_of should return FAILURE when index is out of bounds");
    _compare_lists(expected, actual, "coverage test: ");

    result = index_of(actual, -5);
    ck_assert_msg(result == 0, "index_of expected: 0, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    result = index_of(actual, -4);
    ck_assert_msg(result == 1, "index_of expected: 1, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    result = index_of(actual, -3);
    ck_assert_msg(result == 2, "index_of expected: 2, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    result = index_of(actual, -2);
    ck_assert_msg(result == 3, "index_of expected: 3, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    result = index_of(actual, -1);
    ck_assert_msg(result == 4, "index_of expected: 4, but was %d", result);
    _compare_lists(expected, actual, "coverage test: ");

    // Freeing lists
    _free_list(actual);
    _free_list(expected);
}
END_TEST

Suite *final_suite(void)
{
    Suite *s = suite_create("version2_suite");

    tcase_hack(s, reset_malloc_limits, NULL, test_delete_at_end_null_arguments);
    tcase_hack(s, reset_malloc_limits, NULL, test_delete_at_end_empty);
    tcase_hack(s, reset_malloc_limits, NULL, test_delete_at_end_one_element);
    tcase_hack(s, reset_malloc_limits, NULL, test_delete_at_end_multiple_elements);
    tcase_hack(s, reset_malloc_limits, NULL, test_delete_at_end_multiple_times);

    tcase_hack(s, reset_malloc_limits, NULL, test_index_of_null_arguments);
    tcase_hack(s, reset_malloc_limits, NULL, test_index_of_empty_list);
    tcase_hack(s, reset_malloc_limits, NULL, test_index_of_one_element);
    tcase_hack(s, reset_malloc_limits, NULL, test_index_of_multiple);

    tcase_hack(s, reset_malloc_limits, NULL, test_coverage);

    return s;
}
