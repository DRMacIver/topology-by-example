---
name: 'Michael scale space with dense codes'
family: michael-scale-powers
hypothesis: [single, dense, odd, cofinal]
order: 1
witness:
  s: 'TopologyByExample.MichaelScale.full'
  I: 'Unit'
witness_proofs:
  dense: TopologyByExample.MichaelScale.full_dense
  odd: TopologyByExample.MichaelScale.full_odd
  cofinal: TopologyByExample.MichaelScale.full_cofinal
example: 'michael scale space with dense codes'
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'a Michael scale space with dense codes'
---
## Definition

Take a [Michael scale space](../../families/michael-scale-powers/index.md)
$M_s$ in which the range codes meet every Cantor cylinder and
every range meets the odd numbers. Use the [finite pattern construction](../../families/michael-scale-powers/results/patterns.md),
starting with a dominating scale if $\mathfrak b=\mathfrak d$.

## Description

Its [isolated points are dense](../../families/michael-scale-powers/values/dense-isolated-points.md).
It is [Baire](../../families/michael-scale-powers/results/category.md),
but the [retraction to the finite subsets](../../families/michael-scale-powers/results/odd.md)
prevents it from being strongly Choquet.
