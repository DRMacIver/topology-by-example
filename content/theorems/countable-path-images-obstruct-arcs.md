---
name: Countable path images obstruct arcs in nondiscrete spaces
kind: general
concerns: {properties: [arc-connected, locally-arc-connected, discrete]}
status: lean
lean: TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
---
## Statement

Suppose $X$ is not [discrete](../properties/discrete.md) and the image of every continuous map $I \to X$ is countable. Then $X$ is neither [arc connected](../properties/arc-connected.md) nor [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Because $I$ is uncountable, any injective map $I \to X$ has uncountable image. By hypothesis, $X$ admits no injective path, so every arc-connected subset of $X$ has at most one point.

Since $X$ is not discrete, it has at least two points (every space with at most one point is discrete), so $X$ is not arc connected. If $X$ were locally arc connected, every point $x \in X$ would have an arc-connected neighbourhood $N$, which could only be $\{x\}$; thus every singleton $\{x\}$ would be a neighbourhood of $x$ and hence open, contradicting that $X$ is not discrete. $\blacksquare$
