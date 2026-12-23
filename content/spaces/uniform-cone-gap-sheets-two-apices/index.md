---
name: "Uniform-height cone over the space of two sheets over a Hausdorff gap with two apices"
construction:
  operator: uniform-cone
  args: [gap-sheets-two-apices]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.GapSheets Set.univ)"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the uniform-height cone over the space of two sheets over a Hausdorff gap with two apices"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md). It is [not locally connected](../../theorems/uniform-cone-locally-connected-reflection.md), because $X$ is not locally connected: [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), and $X$ is [totally disconnected](../gap-sheets-two-apices/totally-disconnected.md) but [not Urysohn](../gap-sheets-two-apices/urysohn.md) and so not discrete.

The space $X$ is [Fréchet–Urysohn](../gap-sheets-two-apices/frechet-urysohn.md) and has [countable strong fan tightness](../gap-sheets-two-apices/countable-strong-fan-tightness.md). So [the cone is Fréchet–Urysohn](../../theorems/uniform-cone-frechet-urysohn-strong-fan-tightness.md). It is [separable](../../theorems/uniform-cone-separable.md) and [countably paracompact](../../theorems/uniform-cone-countably-paracompact.md), since $X$ is [separable](../gap-sheets-two-apices/separable.md) and [countably paracompact](../gap-sheets-two-apices/countably-paracompact.md).

The space $X$ is [Hausdorff](../gap-sheets-two-apices/t2.md) and [semiregular](../gap-sheets-two-apices/semiregular.md), but [not Urysohn](../gap-sheets-two-apices/urysohn.md). So the cone is [Hausdorff](../../theorems/uniform-cone-t2.md) and [semiregular](../../theorems/uniform-cone-semiregular.md), but [not Urysohn](../../theorems/uniform-cone-urysohn.md).
