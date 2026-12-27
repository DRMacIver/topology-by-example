---
name: 'Orbits and cardinality'
order: 2
status: lean
lean: TopologyByExample.FiniteLevels.Point.orbit_iff
---
## Statement

Two points belong to the same homeomorphism orbit precisely
when they have the same number of elements.

## Proof

*Equal sizes are necessary.* The [successive derivatives](height.md)
distinguish the levels and are invariant under homeomorphisms.

*Equal sizes suffice.* A bijection
between two equally large finite sets extends to a permutation
of $D$. Permuting the coordinates preserves the space, and both
the permutation and its inverse send basic open sets to basic
open sets. $\blacksquare$
