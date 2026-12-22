---
name: Product of the cofinite right-ray space on $[0,\omega_1]$ and the rationals
construction:
  operator: product
  args: [cofinite-right-ray-omega-one-plus-one, rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteRightRayOmegaOnePlusOne × ℚ
  module: TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
forms:
  subject: the product of the cofinite right-ray space on $[0,\omega_1]$ and the rationals
---
## Definition

The space is the [product](../../operators/product.md) $X\times\mathbb Q$ of the
[cofinite right-ray space](../cofinite-right-ray-omega-one-plus-one/index.md) $X$ on $[0,\omega_1]$ with the
[rationals](../rationals/index.md).

## Description

The first factor is [locally compact](../cofinite-right-ray-omega-one-plus-one/locally-compact.md). The second is
[metrizable](../rationals/metrizable.md), hence [sequential](../../properties/sequential.md), a [$k_2$-space](../../theorems/sequential-implies-k2-space.md) and a
[$k_1$-space](../../theorems/k2-space-implies-k1-space.md). So the product is a $k_1$-space, by the theorem that
[a product of a locally compact space and a $k_1$-space is a $k_1$-space](../../theorems/product-locally-compact-k1-space.md).
It is [not a $k_2$-space](../../theorems/product-k2-space-reflection.md), because $X$ is
[not one](../cofinite-right-ray-omega-one-plus-one/k2-space.md). It is
[nowhere locally compact](../../theorems/product-nowhere-locally-compact-clauses.md), because
[every compact subset of $\mathbb Q$ has empty interior](../rationals/results/compact-sets-have-empty-interior.md).
