---
subject: Binary Search Trees
class: CSC 225
feeling: confident
last-studied: 2025-11-15
slides: School/Year 3/CSC 225/Slides/08-bst.pdf
sample_test: School/Year 3/CSC 225/Tests/Sample Tests/midterm2.pdf
---

# L17 - Binary Search Trees

## BST Property

For any node N:
- All keys in left subtree < N.key
- All keys in right subtree > N.key

This property holds recursively for all subtrees.

## Operations

### Search
```
search(key, node):
  if node == null:
    return null
  if key == node.key:
    return node
  if key < node.key:
    return search(key, node.left)
  else:
    return search(key, node.right)
```

Time complexity: O(h) where h is height
- Best case (balanced): O(log n)
- Worst case (degenerate): O(n)

### Insert
```
insert(key, node):
  if node == null:
    return new Node(key)
  if key < node.key:
    node.left = insert(key, node.left)
  else if key > node.key:
    node.right = insert(key, node.right)
  return node
```

### Delete
Three cases:
1. **No children**: Simply remove the node
2. **One child**: Replace node with its child
3. **Two children**:
   - Find inorder successor (min in right subtree)
   - Replace node's key with successor's key
   - Delete successor

## Tree Traversals

**Inorder** (left, root, right): Gives sorted order
**Preorder** (root, left, right): Good for copying tree
**Postorder** (left, right, root): Good for deleting tree

## Balancing

Unbalanced BSTs degrade to O(n) operations. Solutions:
- AVL trees (strict height balance)
- Red-black trees (relaxed balance)
- B-trees (multi-way trees)

## Key Insights

The BST property enables binary search, but only if the tree stays reasonably balanced. Without balancing, worst-case behavior is no better than a linked list.
