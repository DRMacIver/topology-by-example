---
name: 'A sequence of copies of the closed ordinal space $[0, \omega_1]$'
aliases: []
construction:
  operator: product
  args: [omega-one-plus-one, discrete-naturals]
lean:
  type: OnePoint TopologyByExample.OmegaOne × ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the product of the closed ordinal space $[0, \omega_1]$ and $\mathbb{N}$'
---
## Definition

Let $A$ be [the closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md). The space is the [product](../../operators/product.md) $A \times \mathbb{N}$, where $\mathbb{N}$ is
discrete.

## Description

The space is an [ordinal space](../../theorems/product-ordinal-space-compact-discrete.md): place the copies $A \times \{n\}$ of $A$ one after
another. It is [σ-compact](../../theorems/product-sigma-compact.md) and [not compact](../../theorems/product-compact.md), since
$\mathbb{N}$ is not compact. It does not have the homeomorphism fixed-point property, since
[both factors of a nonempty product with this property have it](../../theorems/product-hfpp-reflects.md) and
[$\mathbb{N}$ does not](../../theorems/discrete-hfpp-implies-subsingleton.md).
