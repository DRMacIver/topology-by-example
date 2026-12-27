---
name: 'Michael scale space with positive odd codes'
family: michael-scale-powers
hypothesis: [single, thin, odd, cofinal]
order: 2
witness:
  s: 'TopologyByExample.MichaelScale.thinScale'
  I: 'Unit'
witness_proofs:
  thin: TopologyByExample.MichaelScale.thin_not_dense
  odd: TopologyByExample.MichaelScale.thin_odd
  cofinal: TopologyByExample.MichaelScale.thin_cofinal
example: 'michael scale space with positive odd codes'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'a Michael scale space with positive odd codes'
---
## Definition

Take the [Michael scale space](../../families/michael-scale-powers/index.md)
obtained by the [positive odd pattern](../../families/michael-scale-powers/results/thin.md),
starting with a dominating scale if $\mathfrak b=\mathfrak d$.

## Description

The nonempty cylinder of sets containing zero meets only the
countable core. Hence the space is [not Baire](../../families/michael-scale-powers/results/category.md).
It has the same [Lindelöf criterion](../../families/michael-scale-powers/results/lindelof.md)
as the [dense version](../michael-scale-dense/index.md).
