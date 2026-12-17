---
name: Product of complementary van Mill–Pol sequence spaces
construction:
  operator: product
  args: [van-mill-pol-stationary-factor, van-mill-pol-costationary-factor]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the product of complementary van Mill–Pol sequence spaces
---
## Definition

The [product](../../operators/product.md) of the [van Mill–Pol stationary sequence space](../van-mill-pol-stationary-factor/index.md) and the [van Mill–Pol co-stationary sequence space](../van-mill-pol-costationary-factor/index.md).

## Description

Both factors are nonempty Baire spaces and hence of second category, yet their product is meagre and thus [not of second category](second-category.md).
