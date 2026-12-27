---
name: Exterior of the Mandelbrot set
aliases: [Mandelbrot exterior, escaping quadratic parameters]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MandelbrotExterior.nonempty}
lean:
  type: TopologyByExample.MandelbrotExterior
  module: TopologyByExample.Spaces.MandelbrotExterior
forms:
  subject: the exterior of the Mandelbrot set
---
## Definition

For $f_c(z)=z^2+c$ the **exterior of the Mandelbrot set** is the set
$$
E=\{c\in\mathbb C:(f_c^n(0))_{n\ge0}\text{ is unbounded}\}
$$
with its subspace topology. This is the complement of the
[Mandelbrot set](../mandelbrot-set/index.md) $M$ in the plane, with infinity excluded.

## Description

The [exterior coordinate](results/chart.md) identifies $E$ with the outside of the
closed unit disc. In particular $E$ is an [open cylinder](results/cylinder.md).
The [fundamental group](results/fundamental-group.md) records the winding number
around the omitted set. Despite the shape of the [boundary](../mandelbrot-boundary/index.md),
$E$ admits a [topological group structure](admits-topological-group-structure.md).
The Julia sets over $E$ form [one quasiconformal conjugacy class](results/conjugacy.md).
