---
name: "Uniform-height cone over the graph with pathless edges over the Bernstein–Niemytzki corkscrew"
construction:
  operator: uniform-cone
  args: [pathless-graph-bernstein-niemytzki-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense TopologyByExample.BernsteinNiemytzkiCorkscrew.Space)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the Bernstein–Niemytzki corkscrew"
---
## Definition

Let $X$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-bernstein-niemytzki-corkscrew/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The other two properties come from the graph, which is [locally connected](../../theorems/pathless-graph-connected.md) and, since $X$ is a [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md) space with more than one point, [not locally path connected](../../theorems/pathless-graph-edges.md).

The cone is [separable](../../theorems/uniform-cone-separable.md), [first countable](../../theorems/uniform-cone-first-countable.md) and [regular](../../theorems/uniform-cone-regular.md), but [not functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). The corkscrew $X$ is [separable](../bernstein-niemytzki-corkscrew/separable.md), [first countable](../bernstein-niemytzki-corkscrew/first-countable.md) and [regular](../bernstein-niemytzki-corkscrew/regular.md), but [not functionally Hausdorff](../bernstein-niemytzki-corkscrew/functionally-hausdorff.md), because every continuous real function takes the same value at its two ends. All four statements pass to the graph, which is [separable](../../theorems/pathless-graph-covering.md), [first countable](../../theorems/pathless-graph-sequences.md) and [regular](../../theorems/pathless-graph-separation.md), but [not functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $X$ is [countably metacompact](../bernstein-niemytzki-corkscrew/countably-metacompact.md) but [not countably paracompact](../bernstein-niemytzki-corkscrew/countably-paracompact.md). The same holds for [the graph](../../theorems/pathless-graph-refinements.md), and so the cone is [countably metacompact](../../theorems/uniform-cone-countably-metacompact.md) but [not countably paracompact](../../theorems/uniform-cone-countably-paracompact.md).

The graph is [meagre](../../theorems/pathless-graph-edges.md) and [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md), so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [not pseudocompact](../../theorems/uniform-cone-pseudocompact.md).
