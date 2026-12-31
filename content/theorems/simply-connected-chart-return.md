---
name: Compact models for chart returns on a simply connected three-manifold
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable, simply-connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Isotopy.chart_germ_of_simplyConnected
---
## Statement

Let $X$ be a [simply connected](../properties/simply-connected.md)
[compact](../properties/compact.md) metric space
[locally Euclidean](../properties/locally-n-euclidean.md) of
dimension three. Let $e:\mathbb R^3\to X$ be an open embedding
and $f$ a homeomorphism of $X$ [isotopic](path-as-point-track.md)
to the identity.

If $f(e(x))\in e(\mathbb R^3)$, there is a compactly supported
homeomorphism $H$ of $\mathbb R^3$ with $e(H(v))=f(e(v))$ on
a neighbourhood of $x$.

## Proof

Choose an isotopy from the identity to $f$ and write
$f(e(x))=e(y)$. By simple connectivity the track of $e(x)$
is homotopic relative to its endpoints to the image under $e$
of the straight segment from $x$ to $y$. Apply the
[chart return theorem](three-dimensional-chart-return.md).
$\blacksquare$
