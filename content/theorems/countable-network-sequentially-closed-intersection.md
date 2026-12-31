---
name: 'Sequentially closed sets and the finite intersection property'
kind: general
concerns:
  properties: [countable-network, sequentially-compact, sequential]
status: lean
lean: TopologyByExample.SequentialNetwork.intersection
---
## Statement

In a [sequentially compact](../properties/sequentially-compact.md)
space with a [countable network](../properties/countable-network.md),
every nonempty family of sequentially closed sets with the finite
intersection property has nonempty intersection.

## Proof

Use a [countable network for sequentially open sets](countable-network-sequentially-closed-refinement.md).
For each of its members disjoint from some set of the family, choose
one such set. These countably many choices suffice, since a point
missing any set of the family lies in a network member disjoint from
that set and so also misses one of the chosen sets.

List the choices as $F_0,F_1,\ldots$, adding an arbitrary member
and repeating entries as needed. Choose $x_n$ in $F_0\cap\cdots\cap F_n$.
A convergent subsequence has limit in each $F_i$ by applying
sequential closedness to a tail, as required. $\blacksquare$
