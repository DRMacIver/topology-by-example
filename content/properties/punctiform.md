---
name: Punctiform
aliases: [totally continuum-disconnected]
role: secondary
lean: TopologyByExample.PunctiformSpace X
lean_invariant: TopologyByExample.Homeomorph.punctiformSpace_iff
forms:
  adjective: punctiform
  predicate: is punctiform
  negation: is not punctiform
  plural: are punctiform
  plural_negation: are not punctiform
---
## Definition

A space $X$ is **punctiform** if every [compact](compact.md)
[connected](connected.md) subset of $X$ has at most one point.

Equivalently, $X$ contains no nondegenerate compact connected subspace. In
particular, the empty space and every one-point space are punctiform.

## Motivation

Punctiformity is a weak disconnectedness condition that rules out nondegenerate continua while still allowing nondegenerate connected subsets that are not compact. Every [totally disconnected](totally-disconnected.md) space is punctiform, and for [locally compact](locally-compact.md) [Hausdorff](t2.md) spaces the two notions are closely tied; in general, however, even a [connected](connected.md) space can be punctiform. It is used in continuum theory and dimension theory to separate spaces that merely lack continua from those that are genuinely disconnected.
