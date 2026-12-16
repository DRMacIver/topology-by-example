---
name: Real line times the natural numbers
aliases: [countable sum of real lines, disjoint union of countably many real lines]
cross_ids:
  pi-base: S000227
  steen-seebach: [32]
construction:
  operator: product
  args: [real-line, discrete-naturals]
lean:
  type: ℝ × ℕ
  module: TopologyByExample.Spaces.General.Bundle15
forms:
  subject: the product of the real line and the natural numbers
---
## Definition

The space is the product $\mathbb{R} \times \mathbb{N}$ of the [real line](../real-line/index.md) with the
[countably infinite discrete space](../discrete-naturals/index.md) $\mathbb{N}$. Each layer
$\mathbb{R} \times \{n\}$ is open and closed and is a copy of the real line, and a set is open
exactly when it meets every layer in an open set. So the space is the disjoint sum of countably
many copies of the real line.

## Description

The space keeps everything the real line has that survives countably many disjoint copies. It is
[metrizable](../../theorems/product-metrizable.md),
[completely metrizable](../../theorems/product-completely-metrizable.md) and
[second countable](../../theorems/product-second-countable.md), and so separable and Lindelöf; it
is [σ-compact](../../theorems/product-sigma-compact.md),
[weakly locally compact](../../theorems/product-weakly-locally-compact.md) and
[locally path connected](../../theorems/product-locally-path-connected.md).

What it loses is everything that needs the whole space at once. It is
[not connected](../../theorems/product-connected.md), since the layers are open and closed, and
yet [not totally disconnected](../../theorems/product-totally-disconnected.md), since each layer is
a connected subset with more than one point. It is
[not pseudocompact](../../theorems/product-pseudocompact-first-factor.md), and so not compact.

The [complement of the closure of the fourteen-set example](results/complement-fourteen-set-closure.md)
is homeomorphic to this space.
