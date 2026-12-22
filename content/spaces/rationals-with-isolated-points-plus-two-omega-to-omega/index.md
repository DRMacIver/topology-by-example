---
name: 'Rational numbers with a dense set of isolated points and two copies of $[0, \omega^\omega]$'
aliases: []
construction:
  operator: sum
  args: [rationals-with-isolated-points, two-omega-to-omega-plus-one]
lean:
  type: "TopologyByExample.RationalsWithIsolatedPoints ⊕ (Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor ⊕ Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor)"
  module: TopologyByExample.Spaces.CountableMetrizableWitnesses
forms:
  subject: 'the disjoint sum of the rational numbers with a dense set of isolated points and two copies of $[0, \omega^\omega]$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers with a dense set of isolated points](../rationals-with-isolated-points/index.md) and [two copies of $[0, \omega^\omega]$](../two-omega-to-omega-plus-one/index.md).

## Description

The space is [countable](../../theorems/sum-countable.md), [metrizable](../../theorems/sum-metrizable.md) and not [scattered](../../theorems/sum-scattered.md). It is not completely metrizable, since [countable completely metrizable spaces are scattered](../../theorems/completely-metrizable-countable-implies-scattered.md). There are infinitely many orbits, because it has a [scattered summand](../../theorems/sum-scattered-infinite-rank-orbits.md) of [infinite Cantor–Bendixson rank](../omega-to-omega-plus-one/finite-cantor-bendixson-rank.md). Both [the first summand](../rationals-with-isolated-points/homeomorphism-fixed-point-property.md) and [two copies of $[0, \omega^\omega]$](../two-omega-to-omega-plus-one/homeomorphism-fixed-point-property.md) have a homeomorphism without fixed points. Hence [so does the sum](../../theorems/sum-hfpp-reflects.md).
