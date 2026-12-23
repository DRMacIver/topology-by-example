---
name: Graph with Bernstein edges over the deleted rational Bernstein–Niemytzki corkscrew
construction:
  operator: bernstein-graph
  args: [deleted-rational-bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the deleted rational Bernstein–Niemytzki corkscrew
---
## Definition

Let $X$ be the [deleted rational Bernstein–Niemytzki corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [Hausdorff](../deleted-rational-bernstein-niemytzki-corkscrew/t2.md), [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md) and [first countable](../deleted-rational-bernstein-niemytzki-corkscrew/first-countable.md), but it is not [completely regular](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [regular](../../theorems/bernstein-graph-separation.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [completely regular](../../theorems/bernstein-graph-regularity.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
