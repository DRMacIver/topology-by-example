---
name: 'Mixed weak powers with finitely many active coordinates at the centre'
family: mixed-weak-powers
hypothesis: [finite, continuum, sigma-compact, contractible]
hypothesis_phrase: '$L$ is finite, $|I|=\mathfrak c$ and $G$ is σ-compact and contractible'
witness:
  I: ℝ
  G: TopologyByExample.WeakProduct.Switch.Line
  L: '(∅ : Set ℝ)'
witness_proofs:
  finite: Set.finite_empty
  continuum: Cardinal.mk_real
example: '$G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\varnothing$'
example_name: 'the mixed weak power of the additive real line with no active coordinates at the centre'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.WeakProductExamples
forms:
  subject: 'a mixed weak power with finitely many active coordinates at the centre'
---
## Definition

Take the [mixed weak power](../../families/mixed-weak-powers/index.md)
$M(G,I,L)$ for a nontrivial connected metrizable topological
group $G$ that is σ-compact and contractible. Let
$|I|=\mathfrak c$ and take $L$ finite.
For example, take $G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\varnothing$.

## Description

The space is an [$H$-space](../../families/mixed-weak-powers/values/h-space.md)
but is [not homogeneous](../../families/mixed-weak-powers/values/not-homogeneous.md).
The all-$\star$ tuple has a singleton
[component](../../families/mixed-weak-powers/results/components.md)
and is [not isolated](../../families/mixed-weak-powers/values/crowded.md).
