---
name: 'Countable power of a Michael scale space'
family: michael-scale-powers
hypothesis: [countable, infinite, dense, odd, cofinal]
order: 4
witness:
  s: 'TopologyByExample.MichaelScale.full'
  I: 'ℕ'
witness_proofs:
  dense: TopologyByExample.MichaelScale.full_dense
  odd: TopologyByExample.MichaelScale.full_odd
  cofinal: TopologyByExample.MichaelScale.full_cofinal
example: 'countable power of a Michael scale space'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'the countable power of a Michael scale space'
---
## Definition

Take the product of countably infinitely many copies of the
[Michael scale space with dense codes](../michael-scale-dense/index.md).

## Description

It is [first countable](../../families/michael-scale-powers/values/first-countable.md)
and [Baire](../../families/michael-scale-powers/results/category.md),
yet a [closed product with Baire space](../../families/michael-scale-powers/results/closed.md)
prevents normality and Lindelöfness.
