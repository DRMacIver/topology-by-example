---
name: Graph with pathless edges over the deleted rational Bernstein–Niemytzki corkscrew
construction:
  operator: pathless-graph
  args: [deleted-rational-bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the deleted rational Bernstein–Niemytzki corkscrew
---
## Definition

Let $X$ be the [deleted rational Bernstein–Niemytzki corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [Hausdorff](../deleted-rational-bernstein-niemytzki-corkscrew/t2.md), [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md) and [first countable](../deleted-rational-bernstein-niemytzki-corkscrew/first-countable.md), but it is not [completely regular](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [regular](../../theorems/pathless-graph-separation.md) and [first countable](../../theorems/pathless-graph-sequences.md), but not [completely regular](../../theorems/pathless-graph-regularity.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
