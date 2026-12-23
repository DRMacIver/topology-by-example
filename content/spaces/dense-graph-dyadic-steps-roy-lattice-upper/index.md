---
name: Graph on a dense set in the space of dyadic step functions with values in Roy's lattice without its lowest line
construction:
  operator: dense-graph
  args: [dyadic-steps-roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the space of dyadic step functions with values in Roy's lattice without its lowest line
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

[Roy's lattice without its lowest line](../roy-lattice-upper/index.md) is [countable](../roy-lattice-upper/countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). It is [first countable](../roy-lattice-upper/first-countable.md) and hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md). So the space $X$ is [Urysohn](../../theorems/dyadic-step-functions-urysohn.md), [second countable](../../theorems/dyadic-step-functions-second-countable.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md), but it is not functionally Hausdorff, since it is [connected](../../theorems/dyadic-step-functions-connected.md) and [countable](../../theorems/dyadic-step-functions-countable.md) and [has more than one point](../../theorems/functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md). So $G(X)$ is [Urysohn](../../theorems/dense-graph-hausdorff-separation.md), [second countable](../../theorems/dense-graph-countable-base.md) and [semiregular](../../theorems/dense-graph-regularity.md), but not [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
