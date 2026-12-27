---
name: 'First uncountable power of a Michael scale space'
family: michael-scale-powers
hypothesis: [uncountable, small, dense, odd, cofinal]
order: 5
witness:
  s: 'TopologyByExample.MichaelScale.full'
  I: 'TopologyByExample.WideDiscrete.First'
witness_proofs:
  dense: TopologyByExample.MichaelScale.full_dense
  odd: TopologyByExample.MichaelScale.full_odd
  cofinal: TopologyByExample.MichaelScale.full_cofinal
  small: TopologyByExample.MichaelScale.first_le
example: 'first uncountable power of a Michael scale space'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'the first uncountable power of a Michael scale space'
---
## Definition

Take $\aleph_1$ copies of the [Michael scale space with dense codes](../michael-scale-dense/index.md)
and give their product the product topology.

## Description

Its [weight](../../families/michael-scale-powers/results/weight.md)
and [density](../../families/michael-scale-powers/results/density.md)
are both $\mathfrak b$. A [closed power of the discrete naturals](../../families/michael-scale-powers/results/naturals.md)
prevents [countable metacompactness](../../families/michael-scale-powers/values/not-countably-metacompact.md).
