---
name: Graph with Bernstein edges over the initial part of the Franklin–Rajagopalan space
construction:
  operator: bernstein-graph
  args: [franklin-rajagopalan-initial]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.FranklinRajagopalanInitial"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the initial part of the Franklin–Rajagopalan space
---
## Definition

Let $X$ be the [initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [Hausdorff](../franklin-rajagopalan-initial/t2.md), [normal](../franklin-rajagopalan-initial/normal.md) and [first countable](../franklin-rajagopalan-initial/first-countable.md), but it is not [Lindelöf](../franklin-rajagopalan-initial/lindelof.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [normal](../../theorems/bernstein-graph-normality.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [Lindelöf](../../theorems/bernstein-graph-countable-base.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
