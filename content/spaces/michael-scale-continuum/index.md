---
name: 'Continuum power of a Michael scale space'
family: michael-scale-powers
hypothesis: [continuum, dense, odd, cofinal]
order: 6
witness:
  s: 'TopologyByExample.MichaelScale.full'
  I: 'ℝ'
witness_proofs:
  dense: TopologyByExample.MichaelScale.full_dense
  odd: TopologyByExample.MichaelScale.full_odd
  cofinal: TopologyByExample.MichaelScale.full_cofinal
  continuum: Cardinal.mk_real
example: 'continuum power of a Michael scale space'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'the continuum power of a Michael scale space'
---
## Definition

Take one copy of the [Michael scale space with dense codes](../michael-scale-dense/index.md)
for each real number and use the product topology.

## Description

A [closed power of the naturals](../../families/michael-scale-powers/results/naturals.md)
prevents [pseudoradiality](../../families/michael-scale-powers/values/not-pseudoradial.md).
The [cardinality](../../families/michael-scale-powers/results/size.md)
is $2^{\mathfrak c}$ and the [weight](../../families/michael-scale-powers/results/weight.md)
is $\mathfrak c$.
