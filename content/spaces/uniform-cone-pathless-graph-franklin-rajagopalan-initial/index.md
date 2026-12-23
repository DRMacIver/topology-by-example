---
name: "Uniform-height cone over the graph with pathless edges over the initial part of the Franklin–Rajagopalan space"
construction:
  operator: uniform-cone
  args: [pathless-graph-franklin-rajagopalan-initial]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense TopologyByExample.FranklinRajagopalanInitial)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the initial part of the Franklin–Rajagopalan space"
---
## Definition

Let $X$ be the [initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-franklin-rajagopalan-initial/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The other two properties come from the graph, which is [locally connected](../../theorems/pathless-graph-connected.md) and, since $X$ is a [Hausdorff](../franklin-rajagopalan-initial/t2.md) space with more than one point, [not locally path connected](../../theorems/pathless-graph-edges.md).

The cone is [separable](../../theorems/uniform-cone-separable.md), [first countable](../../theorems/uniform-cone-first-countable.md) and [normal](../../theorems/uniform-cone-normal-countably-paracompact.md), but [not Lindelöf](../../theorems/uniform-cone-lindelof.md). The space $X$ is [separable](../franklin-rajagopalan-initial/separable.md) and [first countable](../franklin-rajagopalan-initial/first-countable.md) but [not Lindelöf](../franklin-rajagopalan-initial/lindelof.md), and the graph is likewise [separable](../../theorems/pathless-graph-covering.md) and [first countable](../../theorems/pathless-graph-sequences.md) but [not Lindelöf](../../theorems/pathless-graph-lindelof.md).

For the cone to be normal, it is enough that the graph is normal and countably paracompact. It is [normal](../../theorems/pathless-graph-normality.md) and [countably paracompact](../../theorems/pathless-graph-refinements.md), because $X$ is [normal](../franklin-rajagopalan-initial/normal.md) and [countably paracompact](../franklin-rajagopalan-initial/countably-paracompact.md). On the other hand, $X$ is [not perfectly normal](../franklin-rajagopalan-initial/perfectly-normal.md), so [neither is the graph](../../theorems/pathless-graph-separation.md), and therefore the cone is [not completely normal](../../theorems/uniform-cone-not-completely-normal.md).

The graph is [meagre](../../theorems/pathless-graph-edges.md) and [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md), so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [not pseudocompact](../../theorems/uniform-cone-pseudocompact.md).
