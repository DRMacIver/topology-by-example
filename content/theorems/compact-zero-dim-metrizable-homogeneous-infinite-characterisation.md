---
name: Infinite compact zero-dimensional metrizable homogeneous spaces
kind: characterisation
hypotheses: [compact, zero-dimensional, metrizable, homogeneous, ~finite]
spaces: [cantor-set]
status: lean
lean: TopologyByExample.Characterisations.compact_zeroDim_metrizable_homogeneous_infinite
---
## Statement

Every [infinite](../properties/finite.md), [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [metrizable](../properties/metrizable.md), [homogeneous](../properties/homogeneous.md) space is homeomorphic to the [Cantor set](../spaces/cantor-set/index.md).

## Proof

A compact metrizable space is second-countable and $T_1$. If it had an isolated point, homogeneity would force every point to be isolated, making the space discrete and hence finite by compactness, contradicting infiniteness. Thus $X$ is nonempty, compact, zero-dimensional, second-countable, $T_1$, and has no isolated points, so $X \cong 2^{\mathbb{N}}$ by [Brouwer's characterisation](brouwer-cantor-characterisation.md). $\blacksquare$
