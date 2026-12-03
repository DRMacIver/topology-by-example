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

Let $I = [0, 1]$ with its usual topology, and define the continuous *tent map* $T : I \to I$ by
$$T(t) = \min\{2t, 2 - 2t\}.$$
The *bucket-handle continuum* $B$ is the inverse limit of the sequence $(I, T)$: its underlying set is
$$B = \{(x_n)_{n \in \mathbb{N}} \in I^{\mathbb{N}} : T(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\},$$
equipped with the subspace topology inherited from the product topology on $I^{\mathbb{N}}$. For each $n \in \mathbb{N}$, write $\pi_n : B \to I$ for the $n$-th coordinate projection $\pi_n((x_k)_{k \in \mathbb{N}}) = x_n$.

## Description

The space is [compact](compact.md), [connected](connected.md), [metrizable](metrizable.md), and [second countable](second-countable.md). It is an [indecomposable continuum](results/indecomposable.md), although every proper nondegenerate subcontinuum is [an arc](results/proper-subcontinua.md). It is [not locally connected](locally-connected.md) and [not path connected](path-connected.md), yet it is [not totally path disconnected](totally-path-disconnected.md), as it contains nonconstant arcs.
