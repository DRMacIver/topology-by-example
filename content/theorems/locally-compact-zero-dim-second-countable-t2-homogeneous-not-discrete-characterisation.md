---
name: Non-discrete locally compact zero-dimensional second-countable Hausdorff homogeneous spaces
kind: characterisation
hypotheses: [locally-compact, zero-dimensional, second-countable, t2, homogeneous, ~discrete]
spaces: [cantor-set, cantor-set-times-naturals]
status: lean
lean: TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete
---
## Statement

Every [non-discrete](../properties/discrete.md), [locally compact](../properties/locally-compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [homogeneous](../properties/homogeneous.md) space is homeomorphic to the [Cantor set](../spaces/cantor-set/index.md) or to the [product of the Cantor set and the natural numbers](../spaces/cantor-set-times-naturals/index.md).

## Proof

Because $X$ is homogeneous and not discrete, it is nonempty and has no isolated points (a single isolated point would be transported to every point by a homeomorphism, making $X$ discrete). If $X$ is compact, [Brouwer's characterisation](brouwer-cantor-characterisation.md) yields $X \cong 2^{\mathbb{N}}$; if $X$ is not compact, [the locally compact non-compact crowded zero-dimensional characterisation](locally-compact-noncompact-crowded-zero-dim-characterisation.md) yields $X \cong 2^{\mathbb{N}} \times \mathbb{N}$. $\blacksquare$
