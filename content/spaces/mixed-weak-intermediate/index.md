---
name: 'Mixed weak powers with $\aleph_0\le |L|<\mathfrak c$'
family: mixed-weak-powers
hypothesis: [infinite, small, continuum, sigma-compact, contractible]
hypothesis_phrase: '$\aleph_0\le |L|<\mathfrak c$, $|I|=\mathfrak c$ and $G$ is σ-compact and contractible'
witness:
  I: ℝ
  G: TopologyByExample.WeakProduct.Switch.Line
  L: 'TopologyByExample.WeakProduct.Switch.naturals'
witness_proofs:
  infinite: TopologyByExample.WeakProduct.Switch.naturals_infinite
  small: TopologyByExample.WeakProduct.Switch.naturals_small
  continuum: Cardinal.mk_real
example: '$G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\mathbb N$'
example_name: 'the mixed weak power of the additive real line with the natural numbers active at the centre'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.WeakProductExamples
forms:
  subject: 'a mixed weak power with $\aleph_0\le |L|<\mathfrak c$'
---
## Definition

Take the [mixed weak power](../../families/mixed-weak-powers/index.md)
$M(G,I,L)$ for a nontrivial connected metrizable topological
group $G$ that is σ-compact and contractible. Let
$|I|=\mathfrak c$ and take $\aleph_0\le |L|<\mathfrak c$.
For example, take $G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\mathbb N$.

## Description

This [bihomogeneous](../../families/mixed-weak-powers/values/bihomogeneous.md)
[$H$-space](../../families/mixed-weak-powers/values/h-space.md)
[admits no compatible group structure](../../families/mixed-weak-powers/values/not-group.md).
It is [σ-compact](../../families/mixed-weak-powers/values/sigma-compact.md)
and [nonseparable](../../families/mixed-weak-powers/values/nonseparable.md).
