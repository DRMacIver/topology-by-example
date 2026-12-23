---
name: "Graph on a dense set in the deleted sequence of intervals topology times the eventually-zero real sequences"
construction:
  operator: product
  args: [dense-graph-deleted-sequence-of-intervals, finite-support-sequences]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.DeletedSequenceOfIntervals × TopologyByExample.FiniteSupportSequences"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the product of the graph on a dense set in the deleted sequence of intervals topology and the space of eventually-zero real sequences"
---
## Definition

Let $X$ be the [deleted sequence of intervals topology](../deleted-sequence-of-intervals/index.md), and let $G(X)$ be the [graph on a dense set](../dense-graph-deleted-sequence-of-intervals/index.md) in $X$. Let $E$ be the space of [eventually-zero real sequences](../finite-support-sequences/index.md). The space is the [product](../../operators/product.md) $G(X)\times E$.

## Description

The space $X$ is [submetrizable](../deleted-sequence-of-intervals/submetrizable.md) and hence [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md). It is [semiregular](../deleted-sequence-of-intervals/semiregular.md), [second countable](../deleted-sequence-of-intervals/second-countable.md) and [σ-compact](../deleted-sequence-of-intervals/sigma-compact.md), but it is [not regular](../deleted-sequence-of-intervals/index.md). So $G(X)$ is [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), [semiregular](../../theorems/dense-graph-regularity.md), [second countable](../../theorems/dense-graph-countable-base.md) and [σ-compact](../../theorems/dense-graph-covering.md), but [not regular](../../theorems/dense-graph-regularity.md).

The space $E$ is [metrizable](../finite-support-sequences/metrizable.md), [second countable](../finite-support-sequences/second-countable.md) and [σ-compact](../finite-support-sequences/sigma-compact.md), so $G(X)\times E$ is [second countable](../../theorems/product-second-countable.md) and [σ-compact](../../theorems/product-sigma-compact.md). It is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [semiregular](../../theorems/product-semiregular.md), but [not regular](../../theorems/product-regular.md).

The space $E$ is [a countable union of nowhere dense sets](../finite-support-sequences/second-category.md), and hence [so is the product](../../theorems/product-second-category-factors.md), although [$G(X)$ is of second category](../../theorems/dense-graph-edges.md). The graph $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). So is $E$, since it is [injectively path connected](../finite-support-sequences/injectively-path-connected.md) and [locally injectively path connected](../finite-support-sequences/locally-injectively-path-connected.md). So the product is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md). It is [not pseudocompact](../../theorems/product-pseudocompact-first-factor.md), because [$G(X)$ is not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
