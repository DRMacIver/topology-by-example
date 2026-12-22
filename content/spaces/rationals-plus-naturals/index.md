---
name: 'Rational numbers and the natural numbers'
aliases: []
construction:
  operator: sum
  args: [rationals, discrete-naturals]
lean:
  type: "ℚ ⊕ ℕ"
  module: TopologyByExample.Theorems.CountableMetrizableOrbits
forms:
  subject: 'the disjoint sum of the rational numbers and the discrete natural numbers'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers](../rationals/index.md) and the [discrete natural numbers](../discrete-naturals/index.md).

## Description

The space is [countable](../../theorems/sum-countable.md) and [metrizable](../../theorems/sum-metrizable.md). It has [open homeomorphism orbits](../../theorems/sum-open-orbits.md), since [homogeneous spaces have open orbits](../../theorems/homogeneous-implies-open-orbits.md). The map $q \mapsto q + 1$ on $\mathbb Q$ and the map that exchanges $2k$ and $2k + 1$ for all $k$ on $\mathbb N$ have no fixed points, and hence [the sum has a homeomorphism without fixed points](../../theorems/sum-hfpp-reflects.md).
