---
name: 'Rational numbers and countably many convergent sequences'
aliases: []
construction:
  operator: sum
  args: [rationals, discrete-naturals-times-opc-discrete-naturals]
lean:
  type: "ℚ ⊕ (ℕ × OnePoint ℕ)"
  module: TopologyByExample.Theorems.CountableMetrizableOrbits
forms:
  subject: 'the disjoint sum of the rational numbers and countably many convergent sequences'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers](../rationals/index.md) and the [product of the discrete natural numbers and $\mathbb N \cup \{\infty\}$](../discrete-naturals-times-opc-discrete-naturals/index.md).

## Description

The space is [countable](../../theorems/sum-countable.md) and [metrizable](../../theorems/sum-metrizable.md). Its orbits are [not all open](../../theorems/sum-open-orbits.md), since [those of the product are not](../discrete-naturals-times-opc-discrete-naturals/open-orbits.md), but there are [finitely many of them](../../theorems/sum-finitely-many-orbits.md). The map $q \mapsto q + 1$ on $\mathbb Q$ and the map that exchanges $2k$ and $2k + 1$ for all $k$ in the first coordinate of the product have no fixed points, and hence [the sum has a homeomorphism without fixed points](../../theorems/sum-hfpp-reflects.md).
