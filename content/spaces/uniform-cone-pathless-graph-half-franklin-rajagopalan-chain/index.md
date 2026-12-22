---
name: "Uniform-height cone over the graph with pathless edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank"
construction:
  operator: uniform-cone
  args: [pathless-graph-half-franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense TopologyByExample.HalfFranklinRajagopalanChain)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank"
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-half-franklin-rajagopalan-chain/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$. It is obtained from the product $P_G(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The other two properties come from the graph, which is [locally connected](../../theorems/pathless-graph-connected.md) and, since $X$ is [totally separated](../half-franklin-rajagopalan-chain/totally-separated.md), hence [Hausdorff](../../theorems/totally-separated-implies-t2.md), and has more than one point, [not locally path connected](../../theorems/pathless-graph-edges.md).

The cone is [regular](../../theorems/uniform-cone-regular.md) and [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), but [not completely regular](../../theorems/uniform-cone-completely-regular.md). This starts with $X$, which is [regular](../half-franklin-rajagopalan-chain/regular.md) and [totally separated](../half-franklin-rajagopalan-chain/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), but [not completely regular](../half-franklin-rajagopalan-chain/completely-regular.md). The graph is therefore [regular](../../theorems/pathless-graph-separation.md) and [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), but [not completely regular](../../theorems/pathless-graph-regularity.md).

The cone is [separable](../../theorems/uniform-cone-separable.md) but [does not have countable tightness](../../theorems/uniform-cone-countable-tightness-reflection.md). Again $X$ is [separable](../half-franklin-rajagopalan-chain/separable.md) and [fails to have countable tightness](../half-franklin-rajagopalan-chain/countable-tightness.md), and the graph is [separable](../../theorems/pathless-graph-covering.md) and [fails to have countable tightness](../../theorems/pathless-graph-sequences.md).

The graph is [meagre](../../theorems/pathless-graph-edges.md) and [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md), so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [not pseudocompact](../../theorems/uniform-cone-pseudocompact.md).
