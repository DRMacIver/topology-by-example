---
name: "Uniform-height cone over the space of two sheets over a Hausdorff gap with one apex"
construction:
  operator: uniform-cone
  args: [gap-sheets-one-apex]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.GapSheets {true})"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the uniform-height cone over the space of two sheets over a Hausdorff gap with one apex"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md). It is [not locally connected](../../theorems/uniform-cone-locally-connected-reflection.md), because $X$ is not locally connected: [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), and $X$ is [totally separated](../gap-sheets-one-apex/totally-separated.md), hence [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), but it is [not regular](../gap-sheets-one-apex/regular.md) and so not discrete.

The space $X$ is [Fréchet–Urysohn](../gap-sheets-one-apex/frechet-urysohn.md) and has [countable strong fan tightness](../gap-sheets-one-apex/countable-strong-fan-tightness.md). So [the cone is Fréchet–Urysohn](../../theorems/uniform-cone-frechet-urysohn-strong-fan-tightness.md). It is [separable](../../theorems/uniform-cone-separable.md) and [countably paracompact](../../theorems/uniform-cone-countably-paracompact.md), since $X$ is [separable](../gap-sheets-one-apex/separable.md) and [countably paracompact](../gap-sheets-one-apex/countably-paracompact.md).

The space $X$ is [totally separated](../gap-sheets-one-apex/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), and so the cone is [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). It is [semiregular](../../theorems/uniform-cone-semiregular.md) but [not regular](../../theorems/uniform-cone-regular-reflection.md), since $X$ is [semiregular](../gap-sheets-one-apex/semiregular.md) but [not regular](../gap-sheets-one-apex/regular.md).
