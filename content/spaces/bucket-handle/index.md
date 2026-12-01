---
name: Bucket-handle continuum
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.BucketHandle.Space
  module: TopologyByExample.Spaces.IndecomposableExamples
references:
- source: nadler-continuum-theory
  locator: 2.9, p. 22
forms:
  subject: the bucket-handle continuum
---
## Definition


Let $I=[0,1]$ and define the tent map by
$$T(t)=\min\{2t,2-2t\}.$$
The *bucket-handle continuum* is
$$B=\{(x_n)_{n\in\mathbb N}\in I^{\mathbb N}:
       T(x_{n+1})=x_n\text{ for every }n\},$$
with the subspace topology from the product of the usual interval topologies.

## Description


The space is [compact](compact.md), [connected](connected.md),
[metrizable](metrizable.md), and [second countable](second-countable.md).
It is [indecomposable](results/indecomposable.md), although every proper
nondegenerate subcontinuum is [an arc](results/proper-subcontinua.md).
It is [not locally connected](locally-connected.md) and
[not path connected](path-connected.md), but it does contain
[nonconstant arcs](totally-path-disconnected.md).
