---
name: "Uniform-height cone over the graph with pathless edges over the space of words in the layered Moore space"
construction:
  operator: uniform-cone
  args: [pathless-graph-moore-words]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense TopologyByExample.MooreWords.Words)"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the space of words in the layered Moore space"
---
## Definition

Let $X$ be the [space of words in the layered Moore space](../moore-words/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-moore-words/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The space $X$ is [a Moore space](../moore-words/moore-space.md). So it is [regular and Hausdorff](../../theorems/moore-space-implies-regular-hausdorff.md), and it is [developable](../../theorems/moore-space-implies-developable.md), hence [first countable](../../theorems/developable-implies-first-countable.md). It is [not functionally Hausdorff](../moore-words/functionally-hausdorff.md). The graph is therefore [regular](../../theorems/pathless-graph-separation.md) and [first countable](../../theorems/pathless-graph-sequences.md), but [not functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md). It follows that the cone is [regular](../../theorems/uniform-cone-regular.md) and [first countable](../../theorems/uniform-cone-first-countable.md), but [not functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md).

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The graph is [locally connected](../../theorems/pathless-graph-connected.md) and, since $X$ is a Hausdorff space with more than one point, [not locally path connected](../../theorems/pathless-graph-edges.md).

The space $X$ is [metacompact](../moore-words/metacompact.md) but [not countably paracompact](../moore-words/countably-paracompact.md). The same holds for [the graph](../../theorems/pathless-graph-refinements.md), and so the cone is [metacompact](../../theorems/uniform-cone-metacompact.md) but [not countably paracompact](../../theorems/uniform-cone-countably-paracompact.md). The graph is [meagre](../../theorems/pathless-graph-edges.md) and [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md), so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [not pseudocompact](../../theorems/uniform-cone-pseudocompact.md).
