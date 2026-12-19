---
name: Three equivalent tests in locally connected Polish spaces with a contraction or the fixed-point property
kind: general
concerns: {properties: [completely-metrizable, separable, locally-connected, contractible, fixed-point-property, has-countable-dispersion-set, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.polish_tree_tests
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md)
[Polish space](../properties/polish.md) which is
[contractible](../properties/contractible.md) or has the
[fixed-point property](../properties/fixed-point-property.md).
The following three conditions are equivalent.

1. $X$ contains no [circle](../spaces/circle/index.md).
2. $X$ has [covering dimension at most one](../properties/dim-at-most-one.md).
3. $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Each condition implies that $X$ is contractible.

## Proof

The space is nonempty and connected. This follows directly from
contractibility. In the fixed-point case the identity must have a fixed
point and a separation would allow a map sending each side constantly
into the other. Complete metrizability and local connectedness give
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Consequently $X$ is path connected, hence
[arc connected](hausdorff-path-contains-arc.md).

If there is no circle, the unique arcs give
[the dimension bound](no-circle-dimension.md),
[a countable dispersion set](no-circle-countable-dispersion.md)
and [a contraction](no-circle-contraction.md).
In dimension at most one, both
[contractibility](dimension-one-contractible-no-circle.md) and
[the fixed-point property](dimension-one-fixed-point-no-circle.md)
exclude a circle. Under countable dispersion a circle
[cannot contract](dispersion-circle-essential.md), and it is
[also excluded by the fixed-point property](fixed-point-dispersion-no-circle.md).
$\blacksquare$
