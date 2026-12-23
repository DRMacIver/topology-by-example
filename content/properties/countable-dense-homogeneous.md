---
name: Countable dense homogeneous
aliases: [CDH]
role: secondary
lean: TopologyByExample.CountableDenseHomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff
forms:
  adjective: countable dense homogeneous
  predicate: is countable dense homogeneous
  negation: is not countable dense homogeneous
  plural: are countable dense homogeneous
  plural_negation: are not countable dense homogeneous
---
## Definition

A space $X$ is **countable dense homogeneous** if for every pair of countable
dense subsets $D_1, D_2 \subseteq X$ there exists a homeomorphism $h : X \to X$
such that $h(D_1) = D_2$.

In particular, every [discrete](discrete.md) space is countable dense
homogeneous because its only dense subset is the whole space.

## Motivation

Countable dense homogeneity is a strong symmetry condition that implies [homogeneity](homogeneous.md) for connected spaces and captures the richness of the homeomorphism group of classic spaces such as Euclidean spaces, the [Cantor set](../spaces/cantor-set/index.md), the [Hilbert cube](../spaces/hilbert-cube/index.md), and the [rationals](../spaces/rationals/index.md). It is a central topic in geometric and set-theoretic topology, where the existence of non-metrizable or non-[Polish](polish.md) examples interacts with cardinal invariants of the continuum.
