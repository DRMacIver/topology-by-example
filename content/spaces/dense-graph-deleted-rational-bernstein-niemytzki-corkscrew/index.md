---
name: Graph on a dense set in the deleted rational Bernstein–Niemytzki corkscrew
construction:
  operator: dense-graph
  args: [deleted-rational-bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the deleted rational Bernstein–Niemytzki corkscrew
---
## Definition

Let $X$ be the [deleted rational Bernstein–Niemytzki corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [Hausdorff](../deleted-rational-bernstein-niemytzki-corkscrew/t2.md), [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md) and [first countable](../deleted-rational-bernstein-niemytzki-corkscrew/first-countable.md), but it is not [completely regular](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), [regular](../../theorems/dense-graph-separation.md) and [first countable](../../theorems/dense-graph-sequences.md), but not [completely regular](../../theorems/dense-graph-regularity.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
