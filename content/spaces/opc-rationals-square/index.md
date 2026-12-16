---
name: Square of the one-point compactification of the rationals
aliases: ['$\mathbb{Q}^* \times \mathbb{Q}^*$']
cross_ids:
  pi-base: S000031
construction:
  operator: product
  args: [opc-rationals, opc-rationals]
lean:
  type: "OnePoint ℚ × OnePoint ℚ"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle09
---
## Definition

The space is the product $\mathbb{Q}^* \times \mathbb{Q}^*$ of the
[one-point compactification of the rationals](../opc-rationals/index.md) with itself.

## Description

The factor $\mathbb{Q}^*$ is compact and T₁ but not Hausdorff, and
[every neighbourhood of its point $\infty$ is dense](../opc-rationals/results/neighbourhoods-of-infinity-dense.md).
The square is [compact](../../theorems/product-compact.md) and
[T₁](../../theorems/product-t1.md), as a product of compact T₁ spaces. Every neighbourhood of the
corner $(\infty, \infty)$ contains a product of two dense sets, so it is dense as well. Hence the
only regular open set containing $(\infty, \infty)$ is the whole space, and the square is
[not semiregular](semiregular.md). The square has only countably many points, as $\mathbb{Q}^*$ has, but
like $\mathbb{Q}^*$ it is
[not first countable](../../theorems/product-first-countable-first-factor.md).
