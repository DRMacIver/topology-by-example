---
name: A normal binary Souslin tree gives a complete Suslin line
kind: general
status: lean
lean: TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6 (Todorčević), Lemma 6.2 and Theorem 6.3, p. 266; Proposition 3.8, p. 252"
  note: "the tree-to-line correspondence and completion; the terminating-symbol construction below is an explicit version"
---
## Statement

If a normal binary Souslin tree exists, there is a conditionally complete
dense linear order without endpoints whose order topology is nonseparable
and satisfies the countable chain condition.

## Proof

Represent the binary letters by $-1$ and $1$, and extend every node by zeros
after its length. Order the resulting sequences lexicographically. Each node
lies strictly between its two immediate successors. Given two distinct nodes,
all extensions of a suitable immediate successor lie strictly between them.
Thus this order is dense and has no endpoints, and every nonempty open set
contains the extension cone of a node.

Selecting such a node from each member of a disjoint nonempty open family
gives an antichain, so the family is countable. On the other hand, a countable
set of nodes has bounded lengths. At a node of greater length, the interval
between its two successors contains only nodes of at least that length.
This interval misses the countable set, proving nonseparability.

Take the Dedekind completion and remove its two endpoints. The original order
embeds densely and continuously into this complete dense line, so its
countable chain condition passes to the completion and then to the open
interior. A separable densely ordered space has a countable base. Therefore,
if the interior were separable, its embedded original order would also have
a countable base and would be separable, a contradiction. $\blacksquare$
