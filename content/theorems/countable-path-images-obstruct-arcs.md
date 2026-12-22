---
name: Countable path images obstruct arcs in nondiscrete spaces
kind: general
concerns: {properties: [injectively-path-connected, locally-injectively-path-connected, discrete]}
status: lean
lean: TopologyByExample.not_injectivelyPathConnected_and_not_locally_of_countable_ranges
---
## Statement

Suppose $X$ is not [discrete](../properties/discrete.md) and the image of every continuous map $I \to X$ is countable. Then $X$ is neither [injectively path connected](../properties/injectively-path-connected.md) nor [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Because $I$ is uncountable, any injective map $I \to X$ has uncountable image. By hypothesis, $X$ admits no injective path, so every injectively path connected subset of $X$ has at most one point.

Since $X$ is not discrete, it has at least two points (every space with at most one point is discrete), so $X$ is not injectively path connected. If $X$ were locally injectively path connected, every point $x \in X$ would have an injectively path connected neighbourhood $N$, which could only be $\{x\}$; thus every singleton $\{x\}$ would be a neighbourhood of $x$ and hence open, contradicting that $X$ is not discrete. $\blacksquare$
