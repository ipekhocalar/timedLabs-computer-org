#include "linked_list.h"

/** delete_at_end -----------------------------------------------------------------------------
 * @brief Removes the Node at the end of the linked list and frees the node.
 * 
 * Implementation constraints:
 * - If the list argument is NULL or empty, this function should return FAILURE 
 *       and leave the list unchanged.
 * - On successful removal, you should free the removed node, 
 *       but you do not need to free the linked list backing.
 * - No additional header files are needed. All required header files 
 *       are provided in linked_list.h.
 *
 * @example list: [7, -3, 11]
 *    list-after: [7, -3]
 *    (node containing 11 freed)
 *    return SUCCESS
 *
 * @example list: [99]
 *    (node containing 99 freed)
 *    return SUCCESS
 *
 * @example list: []
 *    return FAILURE
 *
 * @example list: NULL
 *    return FAILURE
 *
 * @param list Pointer to the linked list structure to remove the last element of.
 *             The first list node is pointed to by list->head.
 * @return SUCCESS (0) upon successful deletion, or FAILURE (-1) otherwise
 * --------------------------------------------------------------------------------------------
*/
int delete_at_end(LinkedList *list) {
    if (list == NULL || list->head == NULL) {
        return FAILURE; 
    }

    Node *cur = list->head;
    Node *prev = NULL;
    while (cur->next != NULL){
        prev = cur;
        cur = cur->next;
    }

    if (prev == NULL){
        list->head = NULL;
    } 
    else {
        prev->next = NULL;
    }

    free(cur);
    return SUCCESS;
}

/** index_of ----------------------------------------------------------------------------------
 * @brief Finds the index of the first element with the given value (under zero-indexing).
 *
 * Implementation notes:
 * - If the list argument is NULL, this function should return FAILURE.
 * - If the list does not contain the element, this function also should return FAILURE.
 * - No additional header files are needed. All required header files 
 *       are provided in linked_list.h.
 *
 * @example index_of([4, 5, 8, 6, 4], 8) == 2
 * @example index_of([4, 5, 8, 6, 4], 4) == 0
 * @example index_of([4, 5, 8, 6, 4], 9) == FAILURE
 * @example index_of(NULL, 8) == FAILURE
 * 
 * @param list Pointer to the linked list structure to search.
 * @param index The index to search (under zero-indexing).
 * @return the found index (under zero-indexing), or FAILURE (-1) if any above error occurs
 * --------------------------------------------------------------------------------------------
*/
int index_of(LinkedList *list, int value) {
    if (list == NULL || list->head == NULL){
        return FAILURE;
    }

    Node *cur = list->head;
    int index = 0;

    while (cur != NULL){
        if (cur->data == value){
            return index; 
        }
        cur = cur->next;
        index++;
    }
    return FAILURE; 
}