---
name: Graph with pathless edges over the initial part of the Franklin–Rajagopalan space
construction:
  operator: pathless-graph
  args: [franklin-rajagopalan-initial]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.FranklinRajagopalanInitial"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the initial part of the Franklin–Rajagopalan space
---
## Definition

Let $X$ be the [initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [Hausdorff](../franklin-rajagopalan-initial/t2.md), [normal](../franklin-rajagopalan-initial/normal.md) and [first countable](../franklin-rajagopalan-initial/first-countable.md), but it is not [Lindelöf](../franklin-rajagopalan-initial/lindelof.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [normal](../../theorems/pathless-graph-normality.md) and [first countable](../../theorems/pathless-graph-sequences.md), but not [Lindelöf](../../theorems/pathless-graph-lindelof.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
