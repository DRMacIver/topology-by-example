---
name: "Eventually-zero real sequences times the parabolic cap with a deleted sequence"
construction:
  operator: product
  args: [finite-support-sequences, parabolic-cap-deleted-sequence]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FiniteSupportSequences × TopologyByExample.ParabolicCap"
  module: TopologyByExample.Spaces.ParabolicSheets
forms:
  subject: "the product of the space of eventually-zero real sequences and the parabolic cap with a deleted sequence"
---
## Definition

Let $E$ be the space of [eventually-zero real sequences](../finite-support-sequences/index.md), and let $P$ be the [parabolic cap with a deleted sequence](../parabolic-cap-deleted-sequence/index.md). The space is the [product](../../operators/product.md) $E\times P$.

## Description

Both factors are second countable and σ-compact: $E$ has [a countable base](../finite-support-sequences/second-countable.md) and is [a countable union of compact sets](../finite-support-sequences/sigma-compact.md), and the same holds for $P$ ([countable base](../parabolic-cap-deleted-sequence/second-countable.md), [σ-compactness](../parabolic-cap-deleted-sequence/sigma-compact.md)). So the product is [second countable](../../theorems/product-second-countable.md) and [σ-compact](../../theorems/product-sigma-compact.md).

The product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md), since $E$ is [metrizable](../finite-support-sequences/metrizable.md) and $P$ is [functionally Hausdorff](../parabolic-cap-deleted-sequence/functionally-hausdorff.md). It is [not regular](../../theorems/product-regular.md) and [not semiregular](../../theorems/product-semiregular.md), because $P$ is [not regular](../parabolic-cap-deleted-sequence/regular.md) and [not semiregular](../parabolic-cap-deleted-sequence/semiregular.md).

The space $E$ is [a countable union of nowhere dense sets](../finite-support-sequences/second-category.md), and hence [so is the product](../../theorems/product-second-category-factors.md), although $P$ is [of second category](../parabolic-cap-deleted-sequence/second-category.md). The space $P$ is [pseudocompact](../parabolic-cap-deleted-sequence/pseudocompact.md), but the product is [not pseudocompact](../../theorems/product-pseudocompact-first-factor.md), since $E$ is not: the map $(x_n)\mapsto x_0$ is an unbounded continuous function on $E$.

The space $E$ is [injectively path connected](../finite-support-sequences/injectively-path-connected.md) and [locally injectively path connected](../finite-support-sequences/locally-injectively-path-connected.md), and $P$ is [path connected](../parabolic-cap-deleted-sequence/path-connected.md) and [locally path connected](../parabolic-cap-deleted-sequence/locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
