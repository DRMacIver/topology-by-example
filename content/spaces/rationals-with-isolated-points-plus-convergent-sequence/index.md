---
name: 'Rational numbers with a dense set of isolated points and a convergent sequence'
aliases: []
construction:
  operator: sum
  args: [rationals-with-isolated-points, opc-discrete-naturals]
lean:
  type: "TopologyByExample.RationalsWithIsolatedPoints ⊕ OnePoint ℕ"
  module: TopologyByExample.Spaces.CountableMetrizableWitnesses
forms:
  subject: 'the disjoint sum of the rational numbers with a dense set of isolated points and a convergent sequence'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers with a dense set of isolated points](../rationals-with-isolated-points/index.md) and the [one-point compactification $\mathbb N \cup \{\infty\}$ of the discrete natural numbers](../opc-discrete-naturals/index.md).

## Description

The space is [countable](../../theorems/sum-countable.md), [metrizable](../../theorems/sum-metrizable.md) and not [scattered](../../theorems/sum-scattered.md). It is not completely metrizable, since [countable completely metrizable spaces are scattered](../../theorems/completely-metrizable-countable-implies-scattered.md). [Every homeomorphism fixes $\infty$](homeomorphism-fixed-point-property.md).
