---
name: A saturation criterion for almost P-spaces with a σ-locally finite network
kind: general
concerns: {properties: [sigma-locally-finite-network, almost-p-space]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.almostP_iff
---
## Statement

A space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is an [almost P-space](../properties/almost-p-space.md) if and only if
for each point $x$ the intersection $K(x)$ of all its open
neighbourhoods has nonempty interior.

## Proof

In an almost P-space, every $G_\delta$ containing $x$ has nonempty
interior, so [the same holds for $K(x)$](sigma-locally-finite-network-saturation.md).
Conversely, any nonempty $G_\delta$ contains $K(x)$ for each of
its points $x$, since it is an intersection of open sets. $\blacksquare$
