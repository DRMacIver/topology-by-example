---
name: 'Discrete targets on $[0,\omega]$'
aliases: ['$C_p([0,\omega],\mathbb Z/2\mathbb Z)$']
family: ordinal-function-groups
hypothesis: [countable-domain, discrete]
hypothesis_phrase: '$\alpha=0$ and $G$ is discrete'
order: 1
witness:
  α: '0'
  G: 'ZMod 2'
witness_proofs:
  countable-domain: rfl
example: '$\alpha=0$, with $G=\mathbb Z/2\mathbb Z$'
example_name: '$C_p([0,\omega],\mathbb Z/2\mathbb Z)$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on $[0,\omega]$ with discrete target'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\omega]$ with a nontrivial countable discrete group $G$, for
example the two-element group. A function on this domain is a
sequence together with its limit. In a discrete target the sequence
must eventually equal its limit.

## Description

The group is [countably infinite](../../families/ordinal-function-groups/values/countably-infinite.md)
and [metrizable](../../families/ordinal-function-groups/results/countability.md).
It is [meagre in itself](../../families/ordinal-function-groups/values/meagre.md).
