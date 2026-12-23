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

In a countable dense homogeneous space all countable dense subsets are placed in the same way: any one of them can be carried to any other by an autohomeomorphism. The property is meant for [separable](separable.md) spaces, since a [space that is not separable](../theorems/not-separable-implies-countable-dense-homogeneous.md) has it for lack of countable dense subsets. Every [completely metrizable strongly locally homogeneous](../theorems/completely-metrizable-strongly-locally-homogeneous-implies-cdh.md) space is countable dense homogeneous, for example the [real line](../spaces/real-line/index.md) and the [Cantor set](../spaces/cantor-set/index.md). The [rationals](../spaces/rationals/index.md) are homogeneous but not countable dense homogeneous.
