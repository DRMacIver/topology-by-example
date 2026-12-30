---
name: 'Compact subsets of a filter tree are countable if the filter contains the complement of every countable set disjoint from some fixed countable set'
kind: general
concerns: {properties: [compact-sets-countable, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.compact_sets_countable
---
## Statement

Let $\mathcal F$ contain every singleton complement. Suppose there
is a countable set of letters $D$ such that every countable set
disjoint from $D$ has complement in $\mathcal F$. Then
[compact sets are countable](../properties/compact-sets-countable.md)
in the [filter tree](filter-tree-monotonically-normal.md).

## Proof

Take a compact set $K$. At each word $s$, at most finitely many
child cones with labels outside $D$ meet $K$. Indeed, if infinitely
many did, choose countably many such labels $E$. The star at $s$
omitting just $E$ is open. Removing this star from $K\cap C(s)$
leaves a compact set covered by the selected pairwise disjoint child
cones, each of which is indispensable. This is impossible.

Including the labels in $D$, at most countably many child cones
at $s$ meet $K$. Starting from the root, induction on length gives
only countably many prefixes of words of $K$ at each level.
These levels together cover $K$. $\blacksquare$
