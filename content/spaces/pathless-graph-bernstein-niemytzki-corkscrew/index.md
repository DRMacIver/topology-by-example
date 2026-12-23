---
name: Graph with pathless edges over the Bernstein–Niemytzki corkscrew
construction:
  operator: pathless-graph
  args: [bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.BernsteinNiemytzkiCorkscrew.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the Bernstein–Niemytzki corkscrew
---
## Definition

Let $X$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md), [regular](../bernstein-niemytzki-corkscrew/regular.md) and [first countable](../bernstein-niemytzki-corkscrew/first-countable.md), but it is not [functionally Hausdorff](../bernstein-niemytzki-corkscrew/functionally-hausdorff.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [regular](../../theorems/pathless-graph-separation.md) and [first countable](../../theorems/pathless-graph-sequences.md), but not [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
