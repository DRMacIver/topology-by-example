---
name: Graph with Bernstein edges over the Bernstein–Niemytzki corkscrew
construction:
  operator: bernstein-graph
  args: [bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.BernsteinNiemytzkiCorkscrew.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Bernstein–Niemytzki corkscrew
---
## Definition

Let $X$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md), [regular](../bernstein-niemytzki-corkscrew/regular.md) and [first countable](../bernstein-niemytzki-corkscrew/first-countable.md), but it is not [functionally Hausdorff](../bernstein-niemytzki-corkscrew/functionally-hausdorff.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [regular](../../theorems/bernstein-graph-separation.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
