---
name: "Uniform-height cone over the pseudocompact space of branches and limits"
construction:
  operator: uniform-cone
  args: [pseudocompact-branch-limit-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.BranchLimits.Space"
  module: TopologyByExample.Spaces.BranchLimits
forms:
  subject: "the uniform-height cone over the pseudocompact space of branches and limits"
---
## Definition

Let $X$ be the [pseudocompact space of branches and limits](../pseudocompact-branch-limit-space/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [pseudocompact](../../theorems/uniform-cone-pseudocompact.md) but [not countably metacompact](../../theorems/uniform-cone-countably-metacompact.md), although it is [separable](../../theorems/uniform-cone-separable.md), [first countable](../../theorems/uniform-cone-first-countable.md), [completely regular](../../theorems/uniform-cone-completely-regular.md) and [path connected](../../theorems/uniform-cone-path-connected.md).

Every cone is path connected, and the other properties come from $X$. The space $X$ is [pseudocompact](../pseudocompact-branch-limit-space/pseudocompact.md), [separable](../pseudocompact-branch-limit-space/separable.md) and [first countable](../pseudocompact-branch-limit-space/first-countable.md), but [not countably metacompact](../pseudocompact-branch-limit-space/countably-metacompact.md). It is [zero-dimensional](../pseudocompact-branch-limit-space/zero-dimensional.md), and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).

The cone is also [not normal](../../theorems/uniform-cone-normal-reflection.md), because $X$ is not. Indeed $X$ is [Hausdorff](../pseudocompact-branch-limit-space/t2.md), and [a normal pseudocompact Hausdorff space is countably compact](../../theorems/normal-pseudocompact-r0-implies-countably-compact.md). But [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), so $X$ is not countably compact and therefore not normal.

The space $X$ is [scattered](../pseudocompact-branch-limit-space/scattered.md), hence [a Baire space](../../theorems/scattered-implies-baire.md) and [of second category](../../theorems/baire-nonempty-implies-second-category.md). So the cone is [of second category](../../theorems/uniform-cone-second-category.md).
