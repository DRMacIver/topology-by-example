---
name: "Uniform-height cone over the graph with Bernstein edges over the upper half of the Jones chain of Vaughan's space"
construction:
  operator: uniform-cone
  args: [bernstein-graph-half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.HalfVaughanChain)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: "the uniform-height cone over the graph with Bernstein edges over the upper half of the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md), and let $G_B(X)$ be the [graph with Bernstein edges over $X$](../bernstein-graph-half-vaughan-chain/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(G_B(X))$ over $G_B(X)$. It is obtained from the product $G_B(X)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md), but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). Every cone is path connected. The other two properties come from the graph, which is [locally connected](../../theorems/bernstein-graph-connected.md) and, since $X$ is [totally separated](../half-vaughan-chain/totally-separated.md), hence [Hausdorff](../../theorems/totally-separated-implies-t2.md), and has more than one point, [not locally path connected](../../theorems/bernstein-graph-edges.md).

The cone is [regular](../../theorems/uniform-cone-regular.md) and [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), but [not completely regular](../../theorems/uniform-cone-completely-regular.md). This starts with $X$, which is [regular](../half-vaughan-chain/regular.md) and [totally separated](../half-vaughan-chain/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), but [not completely regular](../half-vaughan-chain/completely-regular.md). The graph is therefore [regular](../../theorems/bernstein-graph-separation.md) and [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), but [not completely regular](../../theorems/bernstein-graph-regularity.md).

In the same way first countability passes from [$X$](../half-vaughan-chain/first-countable.md) to [the graph](../../theorems/bernstein-graph-sequences.md) and then to [the cone](../../theorems/uniform-cone-first-countable.md). The graph is [meagre](../../theorems/bernstein-graph-edges.md) and [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md), so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [not pseudocompact](../../theorems/uniform-cone-pseudocompact.md).
