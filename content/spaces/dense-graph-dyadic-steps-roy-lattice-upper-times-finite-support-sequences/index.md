---
name: "Graph on a dense set in the space of dyadic step functions with values in Roy's lattice without its lowest line times the eventually-zero real sequences"
construction:
  operator: product
  args: [dense-graph-dyadic-steps-roy-lattice-upper, finite-support-sequences]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) × TopologyByExample.FiniteSupportSequences"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the product of the graph on a dense set in the space of dyadic step functions with values in Roy's lattice without its lowest line and the space of eventually-zero real sequences"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). Let $G(X)$ be the [graph on a dense set](../dense-graph-dyadic-steps-roy-lattice-upper/index.md) in $X$. Let $E$ be the space of [eventually-zero real sequences](../finite-support-sequences/index.md). The space is the [product](../../operators/product.md) $G(X)\times E$.

## Description

Let $L$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md), so that $X$ is the space $S(L)$ of dyadic step functions with values in $L$. The lattice $L$ is [countable](../roy-lattice-upper/countable.md), [first countable](../roy-lattice-upper/first-countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). So $X$ is [countable](../../theorems/dyadic-step-functions-countable.md), [first countable](../../theorems/dyadic-step-functions-first-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md), [locally connected](../../theorems/dyadic-step-functions-locally-connected.md), [Urysohn](../../theorems/dyadic-step-functions-urysohn.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md). In particular it is [second countable](../../theorems/countable-first-countable-implies-second-countable.md). It is [a countable union of nowhere dense sets](../../theorems/dyadic-step-functions-not-second-category.md). The lattice $L$ is countable and connected and has more than one point, so it is not functionally Hausdorff, because [functionally Hausdorff spaces with fewer than $\mathfrak c$ points are totally separated](../../theorems/functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md). Therefore [neither is $X$](../../theorems/dyadic-step-functions-functionally-hausdorff.md).

The graph $G(X)$ is [second countable](../../theorems/dense-graph-countable-base.md) and [σ-compact](../../theorems/dense-graph-covering.md). It is [Urysohn](../../theorems/dense-graph-hausdorff-separation.md) and [semiregular](../../theorems/dense-graph-regularity.md), but [not functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md).

The space $E$ is [metrizable](../finite-support-sequences/metrizable.md), [second countable](../finite-support-sequences/second-countable.md) and [σ-compact](../finite-support-sequences/sigma-compact.md), so $G(X)\times E$ is [second countable](../../theorems/product-second-countable.md) and [σ-compact](../../theorems/product-sigma-compact.md). It is [Urysohn](../../theorems/product-urysohn.md) and [semiregular](../../theorems/product-semiregular.md), but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md).

The space $E$ is [a countable union of nowhere dense sets](../finite-support-sequences/second-category.md), and hence [so is the product](../../theorems/product-second-category-factors.md), although [$G(X)$ is of second category](../../theorems/dense-graph-edges.md). The graph $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). So is $E$, since it is [injectively path connected](../finite-support-sequences/injectively-path-connected.md) and [locally injectively path connected](../finite-support-sequences/locally-injectively-path-connected.md). So the product is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md). It is [not pseudocompact](../../theorems/product-pseudocompact-first-factor.md), because [$G(X)$ is not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
