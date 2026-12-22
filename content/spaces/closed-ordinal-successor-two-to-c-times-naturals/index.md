---
name: 'A sequence of copies of the closed initial ordinal of $(2^{\mathfrak c})^+$'
aliases: []
construction:
  operator: product
  args: [closed-ordinal-successor-two-to-c, discrete-naturals]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) × ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the product of the closed initial ordinal of $(2^{\mathfrak c})^+$ and $\mathbb{N}$'
---
## Definition

Let $A$ be [the closed initial ordinal of $(2^{\mathfrak c})^+$](../closed-ordinal-successor-two-to-c/index.md). The space is the [product](../../operators/product.md) $A \times \mathbb{N}$, where $\mathbb{N}$ is
discrete.

## Description

The space is an [ordinal space](../../theorems/product-ordinal-space-compact-discrete.md): place the copies $A \times \{n\}$ of $A$ one after
another. It is [σ-compact](../../theorems/product-sigma-compact.md) and [not compact](../../theorems/product-compact.md), since
$\mathbb{N}$ is not compact. It does not have the homeomorphism fixed-point property, since
[both factors of a nonempty product with this property have it](../../theorems/product-hfpp-reflects.md) and
[$\mathbb{N}$ does not](../../theorems/discrete-hfpp-implies-subsingleton.md).
