---
name: 'Vector space targets closed in the line on $[0,\omega_2]$'
aliases: ['$C_p([0,\omega_2],\mathbb R)$']
family: ordinal-function-groups
hypothesis: [second, vector, closed-real]
hypothesis_phrase: '$\alpha=2$ and the underlying space of $G$ admits a compatible real vector space structure and a closed embedding into $\mathbb R$'
order: 5
witness:
  α: '2'
  G: 'ℝ'
witness_proofs:
  second: rfl
  vector: TopologyByExample.vectorTopology
  closed-real: TopologyByExample.OrdinalFunction.real_target
example: '$\alpha=2$, with $G=\mathbb R$'
example_name: '$C_p([0,\omega_2],\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on $[0,\omega_2]$ with a vector space target closed in the line'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\omega_2]$ where the underlying space of $G$ admits a compatible real
topological vector space structure and a closed embedding into the real line.
The real line itself gives $C_p([0,\omega_2],\mathbb R)$.

## Description

The group is a [Hausdorff](../../families/ordinal-function-groups/values/hausdorff.md)
[completely regular](../../families/ordinal-function-groups/values/completely-regular.md)
[$W$-space](../../families/ordinal-function-groups/values/game.md)
that [does not embed](../../families/ordinal-function-groups/results/sigma.md)
in any $\Sigma$-product of first countable spaces. It is also
[metacompact](../../families/ordinal-function-groups/values/metacompact.md)
and admits a [real vector space topology](../../families/ordinal-function-groups/values/vector.md).
