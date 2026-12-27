---
name: A countable dispersion set without a local connectedness hypothesis
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.dispersion
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable Hausdorff
[Baire space](../properties/baire.md) containing no
[circle](../spaces/circle/index.md).
Then $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The space is [locally path connected](homogeneous-contractible-no-circle-local.md).
Contractibility gives paths between all pairs of points, and every path
between distinct points [contains an arc](hausdorff-path-contains-arc.md)
joining them. The [countable dispersion theorem](no-circle-countable-dispersion.md)
applies. $\blacksquare$
