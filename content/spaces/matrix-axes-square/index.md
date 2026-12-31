---
name: 'Square of the union of the matrix axes'
construction:
  operator: product
  args: [matrix-axes, matrix-axes]
lean:
  type: 'TopologyByExample.Alpha.Axes.Example required_pos_tower_2d_number_2d_continuum × TopologyByExample.Alpha.Axes.Example required_pos_tower_2d_number_2d_continuum'
  module: TopologyByExample.Theorems.AlphaProductsAxesModel
forms:
  subject: the square of the union of the matrix axes
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
For the [union of the matrix axes](../matrix-axes/index.md) $X$, take
$X\times X$ with the [product topology](../../operators/product.md).

## Description

The square is [strongly Fréchet–Urysohn](strongly-frechet-urysohn.md)
and hence [has $\alpha_4$](../../theorems/strongly-frechet-urysohn-implies-alpha-4.md).
The [countable power](../matrix-axes-power/index.md) is nonsequential.
