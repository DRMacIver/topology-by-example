---
name: "Uniform-height cone over the graph with pathless edges over the space of two sheets over a Hausdorff gap with two apices"
construction:
  operator: uniform-cone
  args: [pathless-graph-gap-sheets-two-apices]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense (TopologyByExample.GapSheets Set.univ))"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the space of two sheets over a Hausdorff gap with two apices"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-gap-sheets-two-apices/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md). Since $P_G(X)$ is [locally connected](../../theorems/pathless-graph-connected.md) but [not locally path connected](../../theorems/pathless-graph-edges.md), the cone is [locally connected](../../theorems/uniform-cone-locally-connected.md) but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md).

The space $X$ is [Hausdorff](../gap-sheets-two-apices/t2.md) and [semiregular](../gap-sheets-two-apices/semiregular.md), but [not Urysohn](../gap-sheets-two-apices/urysohn.md). So the graph is [Hausdorff but not Urysohn](../../theorems/pathless-graph-hausdorff-separation.md), and it is [semiregular](../../theorems/pathless-graph-regularity.md). Hence the cone is [Hausdorff](../../theorems/uniform-cone-t2.md) and [semiregular](../../theorems/uniform-cone-semiregular.md), but [not Urysohn](../../theorems/uniform-cone-urysohn.md).

Since $X$ is [countably paracompact](../gap-sheets-two-apices/countably-paracompact.md), so are [the graph](../../theorems/pathless-graph-refinements.md) and [the cone](../../theorems/uniform-cone-countably-paracompact.md). The space $X$ is [separable](../gap-sheets-two-apices/separable.md), so [the graph](../../theorems/pathless-graph-covering.md) and [the cone](../../theorems/uniform-cone-separable.md) are separable.
