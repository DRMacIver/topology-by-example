---
name: Infinite closed subsets
status: lean
lean: TopologyByExample.FewMapsLimits.thin
order: 2
---
## Statement

Every infinite subset of the [two-limit space](../index.md)
contains an infinite closed subset.

## Proof

If the complement of the given set is large at every point in
every block, the set itself is closed. Otherwise the set contains
infinitely many children of a single point in a single block.
Split those children into two infinite sets. At least one half is
small at the given point, since their letter sets are disjoint.
This half is small at every other point too, as each point has
only one parent in its block. Its complement is open.
$\blacksquare$
