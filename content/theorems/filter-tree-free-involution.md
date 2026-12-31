---
name: 'Filter trees have fixed-point-free involutions if the filter contains the complement of every singleton'
kind: general
concerns: {properties: [homeomorphism-fixed-point-property, homogeneous]}
status: lean
lean: TopologyByExample.FilterTree.free_involution
---
## Statement

On any [filter tree](filter-tree-monotonically-normal.md) with
nonempty alphabet, if the filter contains the complement of each
singleton, there exists a fixed-point-free involutive homeomorphism.

## Proof

Fix a letter $a$. Partition the tree according to the length $n$
of a word's initial run of $a$'s. The part with index $n$ is the
clopen star at $a^n$ allowing every letter except $a$. For each
$k$ exchange the parts with indices $2k$ and $2k+1$ by replacing
the corresponding prefixes. As in the
[local exchange](filter-tree-supported-swap.md), this is a
homeomorphism between the parts. The pieces form an open partition,
so their exchanges give a continuous involution without fixed
points. $\blacksquare$
