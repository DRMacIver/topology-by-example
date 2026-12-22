---
name: "Uniform-height cone over the graph with pathless edges over Mysior's space"
construction:
  operator: uniform-cone
  args: [pathless-graph-mysior-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense TopologyByExample.Mysior)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over Mysior's space"
---
## Definition

Let $X$ be [Mysior's space](../mysior-space/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-mysior-space/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The other two properties come from the graph, which is [locally connected](../../theorems/pathless-graph-connected.md) and, since $X$ is [totally separated](../mysior-space/totally-separated.md), hence [Hausdorff](../../theorems/totally-separated-implies-t2.md), and has more than one point, [not locally path connected](../../theorems/pathless-graph-edges.md).

The cone is [regular](../../theorems/uniform-cone-regular.md) and [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), but [not completely regular](../../theorems/uniform-cone-completely-regular.md). This starts with $X$, which is [regular](../mysior-space/regular.md) and [totally separated](../mysior-space/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), but [not completely regular](../mysior-space/completely-regular.md). The graph is therefore [regular](../../theorems/pathless-graph-separation.md) and [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), but [not completely regular](../../theorems/pathless-graph-regularity.md).

The graph is [Fréchet–Urysohn](../pathless-graph-mysior-space/frechet-urysohn.md), hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md), but it is [not first countable](../../theorems/pathless-graph-sequences.md), because [$X$ is not](../mysior-space/first-countable.md). So the cone is [sequential](../../theorems/uniform-cone-sequential.md) but [not first countable](../../theorems/uniform-cone-first-countable.md).

The space $X$ is [metacompact](../mysior-space/metacompact.md) but [not countably paracompact](../mysior-space/countably-paracompact.md). The same holds for [the graph](../../theorems/pathless-graph-refinements.md), and so the cone is [metacompact](../../theorems/uniform-cone-metacompact.md) but [not countably paracompact](../../theorems/uniform-cone-countably-paracompact.md).
