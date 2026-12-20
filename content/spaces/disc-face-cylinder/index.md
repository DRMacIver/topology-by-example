---
name: Cylinder over the face space of the attached disc
construction:
  operator: product
  args: [disc-face-space, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FaceDisc.Space × unitInterval
  module: TopologyByExample.Spaces.FaceDisc
forms:
  subject: the cylinder over the face space of the attached disc
---
## Definition

Take the [product](../../operators/product.md) $P\times[0,1]$ of the
[face space of the attached disc](../disc-face-space/index.md) and
the [unit interval](../unit-interval/index.md). A basic neighbourhood
of $(\sigma,t)$ consists of the pairs $(\tau,s)$ with
$\sigma\subseteq\tau$ and $s$ in a relatively open interval about $t$.

## Description

The cylinder is [injectively path connected](../../theorems/product-path-connected-injectively-path-connected.md),
since $P$ is [path connected](../disc-face-space/path-connected.md) and
the interval is [injectively path connected](../unit-interval/injectively-path-connected.md)
with distinct endpoints. The [finite](../disc-face-space/finite.md)
connected space $P$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md).
Both [the face space](../disc-face-space/fixed-point-property.md) and
[the interval](../unit-interval/fixed-point-property.md) have the
fixed-point property. The interval is functionally Hausdorff, so the
[cylinder also has the fixed-point property](../../theorems/product-strongly-connected-fixed-point-property.md).

The interval is [contractible](../unit-interval/contractible.md).
Thus the [fundamental group of the product](../../theorems/product-torsion-free-fundamental-group.md)
is the [infinite cyclic group of the face space](../disc-face-space/results/fundamental-group.md)
times a trivial group. In particular it is torsion-free, and the cylinder
is [not simply connected](../../theorems/product-simply-connected.md).
