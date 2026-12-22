---
name: Cylinder of live and frozen particles
construction:
  operator: product
  args: [moving-particles, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Particles.Space × unitInterval
  module: TopologyByExample.Spaces.Particles
forms:
  subject: the cylinder of live and frozen particles
---
## Definition

Take the [product](../../operators/product.md) $X\times[0,1]$ of the
[space of live and frozen particles](../moving-particles/index.md)
and the [unit interval](../unit-interval/index.md). Basic neighbourhoods
are products of a matching neighbourhood and a relatively open interval.

## Description

The [path connectedness of $X$](../moving-particles/path-connected.md)
and the [injective paths in the interval](../unit-interval/injectively-path-connected.md)
make the cylinder [injectively path connected](../../theorems/product-path-connected-injectively-path-connected.md).
The [configuration space](../moving-particles/h-space.md) and
the [interval](../unit-interval/h-space.md) admit H-space structures, so
[the cylinder does too](../../theorems/product-h-space.md).
It is [not simply connected](../../theorems/product-simply-connected.md)
since the [essential loop in $X$](../moving-particles/simply-connected.md)
remains essential at any fixed height.

Both [the configuration space](../moving-particles/fixed-point-property.md)
and [the interval](../unit-interval/fixed-point-property.md) have
the fixed-point property. Since $X$ is
[strongly connected](../moving-particles/strongly-connected.md)
and the interval is functionally Hausdorff, the
[product has the fixed-point property](../../theorems/product-strongly-connected-fixed-point-property.md).
