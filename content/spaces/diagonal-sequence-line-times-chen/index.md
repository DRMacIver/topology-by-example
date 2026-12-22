---
name: Diagonal sequence line times Chen's core-compact dcpo
construction:
  operator: product
  args: [diagonal-sequence-line, chen-dcpo]
lean:
  type: "TopologyByExample.DiagonalSequenceLine × TopologyByExample.ChenDcpo"
  module: TopologyByExample
forms:
  subject: the product of the diagonal sequence line and Chen's core-compact dcpo
---
## Definition

Let $D$ be the [diagonal sequence line](../diagonal-sequence-line/index.md)
and $C$ be [Chen's core-compact dcpo](../chen-dcpo/index.md).
Give $D \times C$ the [product topology](../../operators/product.md).

## Description

The product is [locally relatively compact](../../theorems/product-locally-relatively-compact.md).
Indeed, each point of $D$ has a
[compact open neighbourhood](../diagonal-sequence-line/locally-compact.md) $K$.
The topology of $D$ [refines that of the real line](../diagonal-sequence-line/submetrizable.md),
so $D$ is Hausdorff and $K$ is closed. Since $C$ is [compact](../chen-dcpo/compact.md),
$K \times C$ is a closed compact neighbourhood of each of its points.
Yet the product is [not locally compact](../../theorems/product-locally-compact-factors.md),
since $C$ [lacks a base of compact neighbourhoods at some point](../chen-dcpo/index.md).

The product is [meagre](../../theorems/product-second-category-factors.md)
because the [open dense sets of points above increasing height bounds](../chen-dcpo/baire.md)
in $C$ pull back to open dense sets with empty intersection.
It is also [not countably metacompact](../../theorems/product-countably-metacompact-first-factor.md),
since the first projection has a continuous section and
[$D$ is not countably metacompact](../diagonal-sequence-line/countably-metacompact.md).
