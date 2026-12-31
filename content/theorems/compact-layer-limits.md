---
name: 'Compact subsets in $\Delta$-spaces and $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [compact, sequentially-compact, delta-set-space, sigma-discrete]
status: lean
lean: TopologyByExample.CompactRefinements.compact_iff_seq
---
## Statement

In a [$\Delta$-space](../properties/delta-set-space.md) or a
[$\sigma$-discrete space](../properties/sigma-discrete.md), a subset is
[compact](../properties/compact.md) exactly when it is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Both hypotheses pass to subspaces. For the $\Delta$ property, intersect
the open expansions of a decreasing sequence with the subspace.
For $\sigma$-discreteness, intersect the discrete pieces with it.

A compact subspace is therefore
[sequentially compact](compact-discrete-covers-sequential-compactness.md).
Conversely, a sequentially compact subspace is countably compact, so
it is compact by the [decreasing set test](countably-compact-delta-set-space-imply-compact.md)
or the [discrete cover test](countably-compact-sigma-discrete-imply-compact.md).
$\blacksquare$
