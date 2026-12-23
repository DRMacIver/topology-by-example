---
name: "Uniform-height cone over the space of words in the layered Moore space"
construction:
  operator: uniform-cone
  args: [moore-words]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.MooreWords.Words"
  module: TopologyByExample.Spaces.LeafBundle024
forms:
  subject: "the uniform-height cone over the space of words in the layered Moore space"
---
## Definition

Let $X$ be the [space of words in the layered Moore space](../moore-words/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md), [first countable](../../theorems/uniform-cone-first-countable.md) and [regular](../../theorems/uniform-cone-regular.md), but [not functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). It is [pseudocompact](../../theorems/uniform-cone-pseudocompact.md) and [metacompact](../../theorems/uniform-cone-metacompact.md), but [not countably paracompact](../../theorems/uniform-cone-countably-paracompact.md).

Apart from path connectedness, which every cone has, these properties come from $X$. The space $X$ is [a Moore space](../moore-words/moore-space.md). So it is [regular and Hausdorff](../../theorems/moore-space-implies-regular-hausdorff.md), and it is [developable](../../theorems/moore-space-implies-developable.md), hence [first countable](../../theorems/developable-implies-first-countable.md). It is [not functionally Hausdorff](../moore-words/functionally-hausdorff.md). It is [pseudocompact](../moore-words/pseudocompact.md) and [metacompact](../moore-words/metacompact.md), but [not countably paracompact](../moore-words/countably-paracompact.md).

The space $X$ is also [of second category](../moore-words/second-category.md) but [not locally connected](../moore-words/locally-connected.md), and so the cone is [of second category](../../theorems/uniform-cone-second-category.md) but [not locally connected](../../theorems/uniform-cone-locally-connected-reflection.md).
