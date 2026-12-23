---
name: "Graph with pathless edges over the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
construction:
  operator: pathless-graph
  args: [gap-sheets-one-apex-plus-thin-rim-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense ((TopologyByExample.GapSheets {true}) ⊕ TopologyByExample.ThinRim.Thin)"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the graph with pathless edges over the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the thin bridge tree on the rim of a punctured fan"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), let $Y$ be the [thin bridge tree on the rim of a punctured fan](../thin-rim-tree/index.md), and let $Z=X\sqcup Y$ be [their disjoint sum](../gap-sheets-one-apex-plus-thin-rim-tree/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(Z)$.

## Description

The space is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [neither path connected nor locally path connected](../../theorems/pathless-graph-edges.md), and it is [meagre](../../theorems/pathless-graph-edges.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).

The space $X$ is [totally separated](../gap-sheets-one-apex/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). The space $Y$ is [T₁](../thin-rim-tree/t1.md) and [perfectly normal](../thin-rim-tree/perfectly-normal.md). So it is [completely regular](../../theorems/normal-r0-implies-completely-regular.md), and hence it is also [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md). Therefore $Z$ is [functionally Hausdorff](../../theorems/sum-functionally-hausdorff.md), and [so is $P_G(Z)$](../../theorems/pathless-graph-hausdorff-separation.md). As [$X$ is semiregular](../gap-sheets-one-apex/semiregular.md) but [not regular](../gap-sheets-one-apex/regular.md), and $Y$ is regular and hence [semiregular](../../theorems/regular-implies-semiregular.md), the space $Z$ is [semiregular](../../theorems/sum-semiregular.md) but [not regular](../../theorems/sum-regular.md). The same holds for [the graph](../../theorems/pathless-graph-regularity.md).

The spaces [$X$](../gap-sheets-one-apex/countably-paracompact.md) and [$Y$](../../theorems/perfectly-normal-implies-countably-paracompact.md) are countably paracompact. So $Z$ is [countably paracompact](../../theorems/sum-countably-paracompact.md), and [so is $P_G(Z)$](../../theorems/pathless-graph-refinements.md). Both $X$ and $Y$ are separable ([$X$](../gap-sheets-one-apex/separable.md), [$Y$](../thin-rim-tree/separable.md)). The space $Y$ has [countable tightness](../thin-rim-tree/countable-tightness.md). So does $X$, because it is [Fréchet–Urysohn](../gap-sheets-one-apex/frechet-urysohn.md), hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and [sequential spaces have countable tightness](../../theorems/sequential-implies-countable-tightness.md). Hence $Z$ is [separable](../../theorems/sum-separable.md) and has [countable tightness](../../theorems/sum-countable-tightness.md), but it is [not sequential](../../theorems/sum-sequential.md), because [$Y$ is not](../thin-rim-tree/sequential.md). So $P_G(Z)$ is [separable](../../theorems/pathless-graph-covering.md), and it has [countable tightness but is not sequential](../../theorems/pathless-graph-sequences.md).
