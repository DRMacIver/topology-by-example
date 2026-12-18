---
name: Disjoint union of two copies of $[0, \omega^\omega]$
aliases: ['$[0, \omega^\omega] \sqcup [0, \omega^\omega]$']
construction:
  operator: sum
  args: [omega-to-omega-plus-one, omega-to-omega-plus-one]
lean:
  type: Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor ⊕ Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: 'the disjoint union of two copies of $[0, \omega^\omega]$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $[0, \omega^\omega] \sqcup [0, \omega^\omega]$ of two copies of the [ordinal space $[0, \omega^\omega]$](../omega-to-omega-plus-one/index.md).

## Description

As the disjoint sum of two copies of $[0, \omega^\omega]$, the space is countable, compact, Hausdorff, and does not have finite Cantor–Bendixson rank, while failing the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) because swapping the two summands fixes no point.
