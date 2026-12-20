---
name: Compact subsets in two topologies of a compact sequential space
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.isCompact_iff_of_compact
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
The [cocountable coarsening](../operators/cocountable-coarsening.md)
of $X$ at any point has exactly the same compact subsets as $X$.

## Proof

Compactness passes to the coarser topology. In the other direction,
the identity back to $X$ has closed inverse images of countable
closed sets. Every compact subset of the coarsening is therefore
[closed in $X$](countable-closed-test-compact-images.md), hence
compact in $X$. $\blacksquare$
