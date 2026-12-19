---
name: Compact subsets are Z-sets in the cube
status: lean
lean: TopologyByExample.VanMillCubes.isZSet_of_isCompact_subset_remainder
order: 3
references:
  - {source: van-mill-2008-rigid-open, locator: '§3, after Proposition 3.1'}
---
## Statement

Every compact subset of $Y$ is a
[Z-set](../../../theorems/hilbert-cube-z-set-approximation.md) in $Q$.

## Proof

A compact subset of $Y$ is closed in $Q$. Since the removed cubes
[form a dense collection](dense-collection.md), the identity map on $Q$
can be uniformly approximated by maps into the removed cubes. All such
maps miss the given compact set. $\blacksquare$
