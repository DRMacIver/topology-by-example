---
name: 'The MAD $\Psi$-space times the rationals'
construction:
  operator: product
  args: [mad-psi-space, rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MADPsiProdRat.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: 'the product of the MAD $\Psi$-space and the rationals'
---
## Definition

Let $\Psi$ be the [MAD $\Psi$-space](../mad-psi-space/index.md), and let $\mathbb{Q}$ be the space of [rational numbers](../rationals/index.md) with the Euclidean topology. The space is their [product](../../operators/product.md) $X = \Psi \times \mathbb{Q}$.

## Description

This space is [Tychonoff](tychonoff-space.md), [homogeneous](homogeneous.md), and [locally countable](locally-countable.md), and has [countable $\pi$-weight](countable-pi-weight.md), but is [not perfectly normal](perfectly-normal.md).
