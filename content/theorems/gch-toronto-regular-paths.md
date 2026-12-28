---
name: Under GCH, nonconstant paths in Toronto spaces of regular cardinality are dense
kind: general
concerns: {properties: [toronto, path-connected, t1, countable-k-network]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoSpace.path_image_gch
---
## Statement

Assume [GCH](../axioms/gch.md). Let $X$ be a [T₁](../properties/t1.md)
[Toronto space](../properties/toronto.md) of infinite regular
cardinality $\kappa$. The image of every nonconstant path in $X$
is dense, contains a sequence tending to every point of $X$, and
has no [countable k-network](../properties/countable-k-network.md).

## Proof

A nonconstant path [forces path connectedness](infinite-toronto-not-totally-path-disconnected-implies-path-connected.md).
Thus $X$ has no isolated point, since such a point would form a
nonempty proper clopen singleton. The path image is uncountable
because [paths in countable T₁ spaces are constant](countable-t1-paths-constant.md).

For each infinite cardinal $\mu<\kappa$, GCH gives
$2^\mu=\mu^+\le\kappa<2^\kappa$. The inequality
$2^\mu<2^\kappa$ also holds for finite $\mu$. The interval $[0,1]$
is compact and [has a countable k-network](second-countable-implies-countable-k-network.md).
Apply the [theorem on uncountable compact images](toronto-regular-compact-images.md).
$\blacksquare$
