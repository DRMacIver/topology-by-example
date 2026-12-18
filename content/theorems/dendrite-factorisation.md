---
name: "Factoring maps through dendrites"
kind: general
concerns: {properties: [compact, metrizable, connected, locally-connected, weak-hausdorff, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.MonotoneLight.dendrite_factor
---
## Statement

Let $A$ be a nonempty compact connected locally connected metrizable
space such that every continuous $A\to S^1$ has a continuous real argument.
Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
Every continuous $f:A\to X$ factors through a
[dendrite](dendrite-hereditary-unicoherence.md), possibly a point,
by a continuous surjection with connected fibres followed by a continuous
map with totally disconnected fibres.

## Proof

The image $B=f(A)$ is closed in $X$ and is
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md). Indeed, the
map onto $B$ is closed by the weak Hausdorff condition applied to each
closed subset of $A$. Distinct fibres are disjoint compact sets, so
disjoint open neighbourhoods of them yield disjoint neighbourhoods of
the corresponding points in $B$. As a closed subspace, $B$ has dimension
at most one.

Take the [monotone–light factorisation](monotone-light-factorisation.md)
$A\to Y\to B$. The compact Hausdorff quotient $Y$ is connected and locally
connected. It is second countable, since the complements of the images
of complements of finite unions of basic opens form a countable base
by compactness of the fibres. Hence $Y$ is metrizable.
The [dimension bound for light maps](light-map-dimension-bound.md)
gives $\dim Y\le 1$. The [argument lifting condition](monotone-image-no-circle.md)
therefore excludes every simple closed curve in $Y$. This makes $Y$ a
dendrite. Composing the second map with the inclusion into $X$ preserves
total disconnectedness of its fibres. $\blacksquare$
