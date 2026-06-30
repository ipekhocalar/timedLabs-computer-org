#ifndef LINKED_LIST_H
#define LINKED_LIST_H

#include <stdlib.h>

#define UNUSED_PARAM(x) ((void) x) // This macro is only used for turning off compiler errors initially

#define SUCCESS 0
#define FAILURE -1
#define NOT_YET_IMPLEMENTED -2

typedef struct LinkedList LinkedList;
typedef struct Node Node;

struct LinkedList {
    Node *head;
};
struct Node {
    int data;
    Node *next;
};

int delete_at_end(LinkedList *list);
int index_of(LinkedList *list, int value);

#endif // LINKED_LIST_H
