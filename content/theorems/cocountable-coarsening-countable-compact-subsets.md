---
name: Countable compact sets in a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [countable, compact, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.isCompact_iff_of_countable
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Any countable subset of $X$ is compact if and only if it is compact
in the [cocountable coarsening](../operators/cocountable-coarsening.md)
at any chosen point.

## Proof

*Compactness in the coarsening.* Use continuity of the identity to the
coarser topology.

*Compactness in the original space.* Every countable closed set remains closed, so
the reverse identity [preserves countable compact sets](countable-closed-test-countable-compact-images.md). $\blacksquare$
