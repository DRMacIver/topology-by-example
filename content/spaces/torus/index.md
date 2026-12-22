---
name: Torus
aliases: ['$T^2$', '$S^1 \times S^1$']
cross_ids:
  pi-base: S000224
construction:
  operator: product
  args: [circle, circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: "let _ := TopologyByExample.Circle.nontrivial; inferInstance"
lean:
  type: Circle × Circle
  module: TopologyByExample.Spaces.Torus
forms:
  subject: the torus
---
## Definition

The **torus** is the product $T^2 = S^1 \times S^1$ of two copies of the
[circle](../circle/index.md) $S^1 = \{z \in \mathbb{C} : |z| = 1\}$, with the
product topology. Equivalently, it is the subspace
$\{(z, w) \in \mathbb{C}^2 : |z| = |w| = 1\}$ of $\mathbb{C}^2 = \mathbb{R}^4$, since
the product topology on a product of two metric spaces is that of the metric
$\max(|z - z'|, |w - w'|)$.

## Description

The torus is the product of two circles, and its properties come from the
circle's. It is [compact](../../theorems/product-compact.md),
[metrizable](../../theorems/product-metrizable.md),
[path connected](../../theorems/product-path-connected.md) and
[locally path connected](../../theorems/product-locally-path-connected.md), since a
product of two spaces with any of these properties has it. Multiplying
coordinates makes it a [compact commutative topological group](results/compact-group.md).
