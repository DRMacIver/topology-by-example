---
name: Rationals times the discrete reals
aliases: [sum of continuum many copies of the rationals, disjoint union of continuum many copies of the rationals]
cross_ids:
  pi-base: S000182
construction:
  operator: product
  args: [rationals, discrete-reals]
lean:
  type: ℚ × WithDiscreteTopology ℝ
  module: TopologyByExample.Spaces.General.Bundle15
forms:
  subject: the product of the rationals and the discrete reals
---
## Definition

The space is the product $\mathbb{Q} \times D$ of the [rational numbers](../rationals/index.md) with an
[uncountable discrete space](../discrete-reals/index.md) $D$, for instance the real line with the
discrete topology. Each layer $\mathbb{Q} \times \{d\}$ is open and closed and is a copy of
$\mathbb{Q}$, and a set is open exactly when it meets every layer in an open set. So the space is
the disjoint sum of uncountably many copies of the rationals.

## Description

Each copy of $\mathbb{Q}$ is metrizable and zero-dimensional, and so is their sum: the space is
[metrizable](../../theorems/product-metrizable.md) and
[zero-dimensional](../../theorems/product-zero-dimensional.md), and so
[totally disconnected](../../theorems/product-totally-disconnected.md). Its uncountably many
disjoint open layers make it
[not separable](../../theorems/product-separable-second-factor.md); it does not even satisfy the
[countable chain condition](../../theorems/product-countable-chain-condition-second-factor.md).

The rationals are a countable union of nowhere dense singletons, so they are not of second
category, and [neither is the product](../../theorems/product-second-category-factors.md). So the
space is an uncountable metrizable space of first category in itself, and it is
[not completely metrizable](../../theorems/product-completely-metrizable.md).
