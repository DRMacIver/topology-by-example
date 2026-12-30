---
name: 'Filter trees of proper filters containing the complement of every singleton are not extremally disconnected'
kind: general
concerns: {properties: [extremally-disconnected, zero-dimensional]}
status: lean
lean: TopologyByExample.FilterTree.not_extremal
---
## Statement

Let $\mathcal F$ be a proper filter containing the complement
of each singleton. Its [filter tree](filter-tree-monotonically-normal.md)
is not [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Fix one letter $a$ and let $U=\bigcup_i C(ia)$. This set is open
and its closure contains the root, since every basic star at the
root contains some entire child cone. Yet each one-letter word
$i$ has an open star omitting $a$ as its next letter and disjoint
from $U$. Thus the closure misses the entire first level, so it
is not open. $\blacksquare$
