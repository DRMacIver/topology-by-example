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

The space $X$ is [completely regular](../../properties/completely-regular.md) and [first countable](../franklin-rajagopalan-initial/first-countable.md), but not [Lindelöf](../franklin-rajagopalan-initial/lindelof.md). The same holds for $G_B(X)$, by the results on [regularity](../../theorems/bernstein-graph-regularity.md), [convergence](../../theorems/bernstein-graph-sequences.md) and [countable bases](../../theorems/bernstein-graph-countable-base.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
