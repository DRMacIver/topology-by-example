---
name: Cylinder of the countable star
construction:
  operator: product
  args: [countable-star, unit-interval]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CWStar.nonempty
    lean_proof: "by have := TopologyByExample.CWStar.nonempty (ι := ℕ); exact inferInstance"
lean:
  type: TopologyByExample.CountableStar × unitInterval
  module: TopologyByExample.Slices.Dispersion.Weak
forms:
  subject: the cylinder of the countable star
---
## Definition

Form the [product](../../operators/product.md) of the
[countable star](../countable-star/index.md) with the
[unit interval](../unit-interval/index.md). It consists of countably
many squares joined along one common edge.

## Description

This [CW-complex](../../properties/cw-complex.md) has the
[fixed-point property](fixed-point-property.md). The star
[fails to be locally compact](../countable-star/locally-compact.md)
at its centre, so the [cylinder criterion](../../theorems/cw-frechet-cylinder.md)
shows that the product fails to be
[Fréchet–Urysohn](../../properties/frechet-urysohn.md).
