---
name: 'Mixed weak powers with $|L|=|I|=\mathfrak c$'
family: mixed-weak-powers
hypothesis: [full, continuum, sigma-compact, contractible]
hypothesis_phrase: '$|L|=|I|$, $|I|=\mathfrak c$ and $G$ is σ-compact and contractible'
witness:
  I: ℝ
  G: TopologyByExample.WeakProduct.Switch.Line
  L: '(Set.univ : Set ℝ)'
witness_proofs:
  full: Cardinal.mk_univ
  continuum: Cardinal.mk_real
example: '$G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\mathbb R$'
example_name: 'the mixed weak power of the additive real line with every coordinate active at the centre'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.WeakProductExamples
forms:
  subject: 'a mixed weak power with $|L|=|I|=\mathfrak c$'
---
## Definition

Take the [mixed weak power](../../families/mixed-weak-powers/index.md)
$M(G,I,L)$ for a nontrivial connected metrizable topological
group $G$ that is σ-compact and contractible. Let
$|I|=\mathfrak c$ and take $|L|=|I|$.
For example, take $G=(\mathbb R,+)$, $I=\mathbb R$ and $L=\mathbb R$.

## Description

The space [admits a compatible group structure](../../families/mixed-weak-powers/values/group.md).
Its [components are contractible](../../families/mixed-weak-powers/results/component-contractions.md),
yet it [fails to be semilocally contractible](../../families/mixed-weak-powers/values/not-semilocally-contractible.md).
It is [semilocally simply connected](../../families/mixed-weak-powers/values/semilocally-simply-connected.md).
