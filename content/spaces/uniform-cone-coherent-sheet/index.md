---
name: Uniform-height cone over the coherent sheet
construction:
  operator: uniform-cone
  args: [coherent-sheet]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.CoherentSheet"
  module: TopologyByExample.Spaces.CoherentSheetGraphs
forms:
  subject: the uniform-height cone over the coherent sheet
---
## Definition

Let $X$ be the [coherent sheet](../coherent-sheet/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md). It is [countably compact](../../theorems/uniform-cone-countably-compact.md), since $X$ is [countably compact](../coherent-sheet/countably-compact.md). The space $X$ is [Fréchet–Urysohn](../coherent-sheet/frechet-urysohn.md) and has [countable strong fan tightness](../coherent-sheet/countable-strong-fan-tightness.md). So [the cone is Fréchet–Urysohn](../../theorems/uniform-cone-frechet-urysohn-strong-fan-tightness.md).

The space $X$ is [totally separated](../coherent-sheet/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), and so the cone is [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). It is [not semiregular](../../theorems/uniform-cone-semiregular.md), since $X$ is [not semiregular](../coherent-sheet/semiregular.md). The cone is of [second category](../../theorems/uniform-cone-second-category.md), since $X$ has isolated points and so is [of second category](../../theorems/isolated-point-implies-second-category.md).
