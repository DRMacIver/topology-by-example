---
name: Double arrow space times the discrete reals
construction:
  operator: product
  args: [double-arrow, discrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleArrowProdDiscReal.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: the product of the double arrow space and the discrete reals
---
## Definition

Let $D$ be Alexandroff's [double arrow space](../double-arrow/index.md), and let $\mathbb{R}_{\mathrm{disc}}$ be the real line carrying the [discrete topology](../discrete-reals/index.md). The space is the [product](../../operators/product.md) $X = D \times \mathbb{R}_{\mathrm{disc}}$, which is topologically the disjoint sum of continuum many clopen copies $D \times \{r\}$ ($r \in \mathbb{R}$) of the double arrow space.

## Description

This space is [Hausdorff](t2.md), [locally compact](locally-compact.md), [homogeneous](homogeneous.md), and a [$G_\delta$-space](gdelta-space.md), and contains a [closed discrete subset of cardinality $\mathfrak{c}$](closed-discrete-continuum.md). However, it does [not embed in a W-group](embeds-in-w-group.md) and is [not proximal](proximal.md).
