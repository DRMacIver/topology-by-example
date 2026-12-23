---
name: "Uniform-height cone over the graph with pathless edges over the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
construction:
  operator: uniform-cone
  args: [pathless-graph-gap-sheets-one-apex-plus-thin-rim-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense ((TopologyByExample.GapSheets {true}) ⊕ TopologyByExample.ThinRim.Thin))"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), let $Y$ be the [thin bridge tree on the rim of a punctured fan](../thin-rim-tree/index.md), and let $Z=X\sqcup Y$ be [their disjoint sum](../gap-sheets-one-apex-plus-thin-rim-tree/index.md). Let $P_G(Z)$ be the [graph with pathless edges over $Z$](../pathless-graph-gap-sheets-one-apex-plus-thin-rim-tree/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(Z))$ over $P_G(Z)$. It is obtained from the product $P_G(Z)\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md). Since $P_G(Z)$ is [locally connected](../../theorems/pathless-graph-connected.md) but [not locally path connected](../../theorems/pathless-graph-edges.md), the cone is [locally connected](../../theorems/uniform-cone-locally-connected.md) but [not locally path connected](../../theorems/uniform-cone-locally-path-connected-reflection.md). It is [meagre](../../theorems/uniform-cone-second-category.md), because [the graph is](../../theorems/pathless-graph-edges.md).

The space $X$ is [semiregular](../gap-sheets-one-apex/semiregular.md) but [not regular](../gap-sheets-one-apex/regular.md), and it is [Hausdorff](../../theorems/totally-separated-implies-t2.md), because it is [totally separated](../gap-sheets-one-apex/totally-separated.md). The space $Y$ is [T₁](../thin-rim-tree/t1.md) and [perfectly normal](../thin-rim-tree/perfectly-normal.md), hence [completely regular](../../theorems/normal-r0-implies-completely-regular.md) and [semiregular](../../theorems/regular-implies-semiregular.md). So $Z$ is a T₁ space that is [semiregular](../../theorems/sum-semiregular.md) but [not regular](../../theorems/sum-regular.md). The same holds for [the graph](../../theorems/pathless-graph-regularity.md). Hence the cone is [semiregular](../../theorems/uniform-cone-semiregular.md) but [not regular](../../theorems/uniform-cone-regular-reflection.md).

The spaces [$X$](../gap-sheets-one-apex/countably-paracompact.md) and [$Y$](../../theorems/perfectly-normal-implies-countably-paracompact.md) are countably paracompact. So $Z$ is [countably paracompact](../../theorems/sum-countably-paracompact.md), and the property passes to [the graph](../../theorems/pathless-graph-refinements.md) and to [the cone](../../theorems/uniform-cone-countably-paracompact.md). Both $X$ and $Y$ are separable ([$X$](../gap-sheets-one-apex/separable.md), [$Y$](../thin-rim-tree/separable.md)). The space $Y$ has [countable tightness](../thin-rim-tree/countable-tightness.md). So does $X$, because it is [Fréchet–Urysohn](../gap-sheets-one-apex/frechet-urysohn.md), hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and [sequential spaces have countable tightness](../../theorems/sequential-implies-countable-tightness.md). Hence $Z$ is [separable](../../theorems/sum-separable.md) and has [countable tightness](../../theorems/sum-countable-tightness.md), but it is [not sequential](../../theorems/sum-sequential.md), because [$Y$ is not](../thin-rim-tree/sequential.md). So [the graph has countable tightness but is not sequential](../../theorems/pathless-graph-sequences.md). The same holds for the cone, which has [countable tightness](../../theorems/uniform-cone-countable-tightness.md) but is [not sequential](../../theorems/uniform-cone-sequential.md).
