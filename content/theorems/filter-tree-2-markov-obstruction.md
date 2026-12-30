---
name: 'A filter tree is not 2-Markov Menger if no sequence in some uncountable set of letters converges along the filter'
kind: general
concerns: {properties: [2-markov-menger, anticompact, strategically-menger]}
status: lean
lean: TopologyByExample.FilterTree.not_two_markov
---
## Statement

Let $\mathcal F$ contain the complement of every singleton.
Suppose the alphabet has an uncountable subset $J$ from which
no sequence is eventually in each member of $\mathcal F$.
Then the [filter tree](filter-tree-monotonically-normal.md)
is not [2-Markov Menger](../properties/2-markov-menger.md).

## Proof

For each word $s$, every infinite family of child cones with
distinct labels in $J$ has an infinite locally finite subfamily.
Indeed some $A\in\mathcal F$ omits infinitely many of those labels.
Otherwise an injective sequence of labels from that family would
eventually lie in each filter member. Retain the cones with omitted
labels. Their union misses the star $B(s,A)$, and every proper
extension of $s$ lies in a single child cone. Outside $C(s)$ use
the open complement of that cone.

Apply the [grid obstruction](locally-finite-grid-obstructs-2-markov-menger.md)
to the words $ij$ for $i,j\in J$. Rows lie in distinct child cones
at the root, and the individual points of row $i$ lie in distinct
child cones at $i$. Both required thinnings follow. $\blacksquare$
