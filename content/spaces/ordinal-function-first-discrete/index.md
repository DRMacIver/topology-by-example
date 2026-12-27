---
name: 'Discrete targets on $[0,\omega_1]$'
aliases: ['$C_p([0,\omega_1],\mathbb Z/2\mathbb Z)$']
family: ordinal-function-groups
hypothesis: [first, discrete]
hypothesis_phrase: '$\alpha=1$ and $G$ is discrete'
order: 3
witness:
  α: '1'
  G: 'ZMod 2'
witness_proofs:
  first: rfl
example: '$\alpha=1$, with $G=\mathbb Z/2\mathbb Z$'
example_name: '$C_p([0,\omega_1],\mathbb Z/2\mathbb Z)$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on $[0,\omega_1]$ with discrete target'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\omega_1]$ with a nontrivial countable discrete group $G$.
For the two-element group a continuous function is the indicator
of a clopen set, and addition is symmetric difference.

## Description

This group has [cardinality $\aleph_1$](../../families/ordinal-function-groups/values/aleph-one.md).
It [embeds in a $\Sigma$-product](../../families/ordinal-function-groups/results/sigma.md)
of first countable spaces and is
[metacompact](../../families/ordinal-function-groups/values/metacompact.md),
although it is [neither normal nor countably paracompact](../../families/ordinal-function-groups/results/countability.md).
