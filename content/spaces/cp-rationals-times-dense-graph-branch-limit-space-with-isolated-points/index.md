---
name: '$C_p(\mathbb Q)$ times the graph on a dense set in the space of branches and limits with isolated points'
construction:
  operator: product
  args: [cp-rationals, dense-graph-branch-limit-space-with-isolated-points]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨ContinuousMap.const ℚ 0⟩, Classical.arbitrary _⟩"}
lean:
  type: "TopologyByExample.PointwiseFunctionSpace ℚ ℝ × TopologyByExample.DenseGraph.onDense TopologyByExample.BranchLimits.SumSpace"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: 'the product of $C_p(\mathbb Q)$ and the graph on a dense set in the space of branches and limits with isolated points'
---
## Definition

Let $C_p(\mathbb Q)$ be the [pointwise function space on the rationals](../cp-rationals/index.md), and let $G$ be the [graph on a dense set in the space of branches and limits with isolated points](../dense-graph-branch-limit-space-with-isolated-points/index.md). The space is the [product](../../operators/product.md) $C_p(\mathbb Q)\times G$.

## Description

Let $X$ be the [space of branches and limits with isolated points](../branch-limit-space-with-isolated-points/index.md), so that $G=G(X)$. Since $X$ is [separable](../branch-limit-space-with-isolated-points/separable.md), [first countable](../branch-limit-space-with-isolated-points/first-countable.md), [zero-dimensional](../branch-limit-space-with-isolated-points/zero-dimensional.md) and [Hausdorff](../branch-limit-space-with-isolated-points/t2.md), the graph $G$ is [separable](../../theorems/dense-graph-covering.md), [first countable](../../theorems/dense-graph-sequences.md) and [completely regular](../../theorems/dense-graph-regularity.md). The space $C_p(\mathbb Q)$ is [metrizable](../../theorems/pointwise-function-space-metrizable.md) and [separable](../../theorems/pointwise-function-space-separable.md). So the product is [completely regular](../../theorems/product-completely-regular.md), [first countable](../../theorems/product-first-countable.md) and [separable](../../theorems/product-separable.md).

The space $X$ is [not countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). Hence [neither is $G$](../../theorems/dense-graph-refinements.md), and [neither is the product](../../theorems/product-countably-metacompact-second-factor.md).

The space $C_p(\mathbb Q)$ is [a countable union of nowhere dense sets](../../theorems/pointwise-function-space-meagre.md), and hence [so is the product](../../theorems/product-second-category-factors.md), although [the graph $G$ is of second category](../../theorems/dense-graph-edges.md). The space $C_p(\mathbb Q)$ is [contractible](../../theorems/pointwise-function-space-contractible.md) and [locally path connected](../../theorems/pointwise-function-space-locally-path-connected.md), hence connected and locally connected, and $G$ is [connected and locally connected](../../theorems/dense-graph-connected.md). So the product is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md).
