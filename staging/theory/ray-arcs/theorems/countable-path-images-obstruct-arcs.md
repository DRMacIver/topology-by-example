---
name: Countable path images obstruct arcs in nondiscrete spaces
kind: general
concerns: {properties: [arc-connected, locally-arc-connected, discrete]}
status: lean
lean: TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
---
## Statement

Suppose $X$ is nondiscrete and the image of every continuous map $[0,1]\to X$
is countable. Then $X$ is neither [arc connected](../properties/arc-connected.md)
nor [locally arc connected](../properties/locally-arc-connected.md).

## Proof

An injective path has uncountable image, so no such path exists in $X$ or in
any subspace of $X$. Consequently every arc connected subset has at most one
point. A nondiscrete space has more than one point, so it fails to be arc
connected. If it were locally arc connected, every point would have an arc
connected open neighbourhood, which would have to be its singleton. This
would make the space discrete. $\blacksquare$
