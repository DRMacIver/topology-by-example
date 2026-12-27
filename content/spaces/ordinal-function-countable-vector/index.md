---
name: 'Vector space targets closed in the line on $[0,\omega]$'
aliases: ['$C_p([0,\omega],\mathbb R)$']
family: ordinal-function-groups
hypothesis: [countable-domain, vector, closed-real]
hypothesis_phrase: '$\alpha=0$ and the underlying space of $G$ admits a compatible real vector space structure and a closed embedding into $\mathbb R$'
order: 2
witness:
  α: '0'
  G: 'ℝ'
witness_proofs:
  countable-domain: rfl
  vector: TopologyByExample.vectorTopology
  closed-real: TopologyByExample.OrdinalFunction.real_target
example: '$\alpha=0$, with $G=\mathbb R$'
example_name: '$C_p([0,\omega],\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on $[0,\omega]$ with a vector space target closed in the line'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\omega]$ where the underlying space of $G$ admits a compatible real
topological vector space structure and a closed embedding into the real line.
The real line itself gives the space of convergent real sequences
with pointwise tests on the terms and on the limit.

## Description

This [metrizable](../../families/ordinal-function-groups/results/countability.md)
group has [cardinality $\mathfrak c$](../../families/ordinal-function-groups/values/continuum.md).
Straight segments give nonconstant paths in $G$, so the group is
[not $\sigma$-compact](../../families/ordinal-function-groups/values/not-sigma-compact.md)
and [not countable-dimensional](../../families/ordinal-function-groups/values/not-countable-dimensional.md).
