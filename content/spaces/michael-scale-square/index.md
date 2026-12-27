---
name: 'Square of a Michael scale space'
family: michael-scale-powers
hypothesis: [finite, dense, odd, cofinal]
order: 3
witness:
  s: 'TopologyByExample.MichaelScale.full'
  I: 'Fin 2'
witness_proofs:
  dense: TopologyByExample.MichaelScale.full_dense
  odd: TopologyByExample.MichaelScale.full_odd
  cofinal: TopologyByExample.MichaelScale.full_cofinal
example: 'square of a Michael scale space'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'the square of a Michael scale space'
---
## Definition

Take the square of the [Michael scale space with dense codes](../michael-scale-dense/index.md) with the product topology.

## Description

Under $\mathfrak b=\aleph_1$ the square is both [Hurewicz and
Rothberger](../../families/michael-scale-powers/results/finite.md).
If the first factor is replaced by just the range codes with their
ordinary topology, the [diagonal](../../families/michael-scale-powers/results/diagonal.md)
obstructs Lindelöfness.
