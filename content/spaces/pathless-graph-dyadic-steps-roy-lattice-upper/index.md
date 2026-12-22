---
name: Graph with pathless edges over the space of dyadic step functions with values in Roy's lattice without its lowest line
construction:
  operator: pathless-graph
  args: [dyadic-steps-roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the space of dyadic step functions with values in Roy's lattice without its lowest line
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

[Roy's lattice without its lowest line](../roy-lattice-upper/index.md) is [countable](../roy-lattice-upper/countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). It is [first countable](../roy-lattice-upper/first-countable.md) and hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md). So the space $X$ is [Urysohn](../../theorems/dyadic-step-functions-urysohn.md), [second countable](../../theorems/dyadic-step-functions-second-countable.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md), but it is not functionally Hausdorff, since it is [connected](../../theorems/dyadic-step-functions-connected.md) and [countable](../../theorems/dyadic-step-functions-countable.md) and [has more than one point](../../theorems/functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md). So $P_G(X)$ is [Urysohn](../../theorems/pathless-graph-hausdorff-separation.md), [second countable](../../theorems/pathless-graph-second-countable.md) and [semiregular](../../theorems/pathless-graph-regularity.md), but not [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
