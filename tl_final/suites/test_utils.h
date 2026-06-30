#include "../linked_list.h"
#include <check.h>
#include <stdlib.h>

#define STRINGIFY(x) #x
#define TOSTRING(x) STRINGIFY(x)

#define tcase_hack(suite, setup_fixture, teardown_fixture, func)        \
    {                                                                   \
        TCase *tc = tcase_create(STRINGIFY(func));                      \
        tcase_add_checked_fixture(tc, setup_fixture, teardown_fixture); \
        tcase_add_test(tc, func);                                       \
        suite_add_tcase(s, tc);                                         \
    }

#define ck_assert_eq_msg(expected, actual, var_name, msg_prefix) (ck_assert_msg(expected == actual, "%sExpected `%s`: %d, actual: %d", msg_prefix, var_name, expected, actual))

#define ck_assert_enum_eq_msg(expected, actual, var_name, enum_str_arr, msg_prefix) (ck_assert_msg(expected == actual, "%sExpected `%s`: %s, actual: %s", msg_prefix, var_name, enum_str_arr[expected], enum_str_arr[actual]))

#define ck_assert_str_eq_msg(expected, actual, var_name, msg_prefix) (ck_assert_msg(!strcmp(expected, actual), "%sExpected `%s`: \"%s\", actual: \"%s\"", msg_prefix, var_name, expected, actual))

#define OUT_ARR_LENGTH 100

extern LinkedList *_create_list(void);
extern int *_create_out_array(void);

extern void _compare_lists(LinkedList *expected, LinkedList *actual, char *msg_prefix);
extern void _compare_out_arrays(int *expected, int *actual, char *msg_prefix);

extern void _insert_multiple(LinkedList *list, int *nodes, int numNodes);
extern void _insert_at_start(LinkedList *list, int value);
extern void _insert_at_end(LinkedList *list, int value);
extern void _delete_at_end(LinkedList *list);

extern void _write_to_array(LinkedList *list, int *outArray);

extern void _free_list(LinkedList *list);
extern void _free_out_arr(int *arr);