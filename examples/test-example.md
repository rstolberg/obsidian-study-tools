# Practice Test: [[L17 - Binary Search Trees]]

**Generated:** 2025-11-15

---

## Questions

1) What is the BST property, and why must it hold recursively for all subtrees?




2) Given a BST with the following keys inserted in order: 50, 30, 70, 20, 40, 60, 80. Draw the resulting tree.




3) What is the time complexity of searching for a key in a BST? Explain both best and worst case scenarios.
a) O(1) for both cases
b) O(log n) best case, O(n) worst case
c) O(n) for both cases
d) O(log n) for both cases




4) True or False: An inorder traversal of a BST always produces keys in sorted order.




5) You need to delete a node with two children from a BST. Describe the algorithm step-by-step. Why can't you simply remove the node?




6) Compare the trade-offs between AVL trees and Red-Black trees for maintaining BST balance. When would you choose one over the other?




7) A degenerate BST is one where each node has at most one child (essentially a linked list). What insertion order would create a degenerate tree from the keys [1, 2, 3, 4, 5]?




8) Given this pseudocode for BST insert, identify the bug:
```
insert(key, node):
  if key < node.key:
    node.left = insert(key, node.left)
  else:
    node.right = insert(key, node.right)
  return node
```




9) Explain why postorder traversal is preferred when deleting an entire tree. What would go wrong with preorder?




10) A BST has height h = 4 and is perfectly balanced. What is the minimum and maximum number of nodes it could contain?




---

## Answer Key

**1) BST Property**

The BST property states that for any node N, all keys in its left subtree must be strictly less than N.key, and all keys in its right subtree must be strictly greater than N.key.

It must hold recursively because if it only held at the root, you could have violations deeper in the tree that would break the binary search algorithm. When you go left or right, you're making a decision based on the assumption that the subtree you're entering also satisfies the BST property.

**Key concept:** Recursive invariant, structural property

**2) Tree drawing**

Inserting 50, 30, 70, 20, 40, 60, 80 in order:

```
        50
       /  \
      30   70
     / \   / \
    20 40 60 80
```

**3) Time complexity**

**Answer:** b) O(log n) best case, O(n) worst case

**Explanation:** In a balanced BST, each comparison eliminates half the remaining nodes, giving O(log n). In the worst case (degenerate tree that's essentially a linked list), you might need to traverse all n nodes.

**4) Inorder traversal**

**Answer:** True

Inorder traversal visits nodes in left-root-right order, which naturally produces sorted output due to the BST property.

**5) Deleting node with two children**

**Step-by-step:**
1. Find the inorder successor (minimum node in right subtree)
2. Copy the successor's key to the node being deleted
3. Recursively delete the successor (which has at most one child)

You can't simply remove the node because it has two children and removing it would break the tree structure. You need to replace it with a value that maintains the BST property.

**6) AVL vs Red-Black trees**

**AVL trees:**
- Stricter balancing (height difference ≤ 1)
- Faster lookups
- Slower insertions/deletions (more rotations)
- Best for read-heavy workloads

**Red-Black trees:**
- Relaxed balancing (longer paths ≤ 2x shorter paths)
- Faster insertions/deletions
- Slightly slower lookups
- Best for write-heavy workloads

**7) Degenerate tree**

Inserting in sorted order: [1, 2, 3, 4, 5] or reverse sorted [5, 4, 3, 2, 1] creates a degenerate tree where each node has only a right child or only a left child, respectively.

**8) Bug identification**

The bug: missing null check. If node is null initially, the code will crash with a null pointer exception. Should be:

```
insert(key, node):
  if node == null:
    return new Node(key)
  // ... rest of code
```

**9) Postorder for deletion**

Postorder (left, right, root) ensures you delete children before their parent. If you used preorder (root, left, right), you'd delete the parent first and lose references to its children, causing a memory leak.

**10) Height 4 balanced tree**

A perfectly balanced BST with height h has exactly 2^(h+1) - 1 nodes.

With h = 4: 2^5 - 1 = 31 nodes

Minimum (for complete tree of height 4): 15 nodes
Maximum (perfect tree): 31 nodes

---

## Self-Assessment

**Areas needing review:**

-

**Questions to ask professor/TA:**

-

**Notes:**

-

**Score:**
/10 =
