---
name: Recovering a pointed sequential space from its cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [sequential, unique-sequential-limits, gdelta-points, countable]
status: lean
lean: TopologyByExample.CocountableAt.homeomorphic_iff_of_sequential
---
## Statement

Suppose $X,Y$ are [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
$X$ is uncountable and $Y$ has [$G_\delta$ points](../properties/gdelta-points.md).
The [cocountable coarsenings](../operators/cocountable-coarsening.md)
at $p\in X$ and $q\in Y$ are homeomorphic if and only if some
homeomorphism $X\to Y$ carries $p$ to $q$.

## Proof

*Recovering the marked spaces.* Any homeomorphism of the coarsenings preserves sequences and
their limits in both directions. These are the
[original sequences and limits](cocountable-coarsening-sequential-input.md),
so sequentiality gives a homeomorphism of the original spaces.
The [criterion for maps between coarsenings](cocountable-coarsening-continuous-between.md)
forces $p$ to go to $q$, since an injection with uncountable
domain cannot be constant off a countable set.

*Recovering the coarsenings.* A homeomorphism preserving the marks and its inverse preserve
openness and countability of complements. $\blacksquare$
