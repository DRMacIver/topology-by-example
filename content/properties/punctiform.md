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

A punctiform space contains no continuum with more than one point, although it may contain connected sets that are not compact. Every [totally disconnected](../theorems/totally-disconnected-implies-punctiform.md) space is punctiform, and for [compact](../theorems/compact-punctiform-implies-totally-disconnected.md) spaces the two properties agree. In general they are very different: the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md) is metrizable, connected and punctiform. Every punctiform space is [totally path disconnected](../theorems/punctiform-implies-totally-path-disconnected.md).
