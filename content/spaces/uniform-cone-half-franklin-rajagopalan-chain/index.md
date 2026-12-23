---
name: "Uniform-height cone over the upper half of the Jones chain of the Franklin–Rajagopalan plank"
construction:
  operator: uniform-cone
  args: [half-franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.HalfFranklinRajagopalanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the uniform-height cone over the upper half of the Jones chain of the Franklin–Rajagopalan plank"
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md), [regular](../../theorems/uniform-cone-regular.md) and [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), but [not completely regular](../../theorems/uniform-cone-completely-regular.md). It is also [sequentially compact](../../theorems/uniform-cone-sequentially-compact.md) and [separable](../../theorems/uniform-cone-separable.md).

Apart from path connectedness, which every cone has, these properties come from $X$. The half chain is [regular](../half-franklin-rajagopalan-chain/regular.md) and [totally separated](../half-franklin-rajagopalan-chain/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [not completely regular](../half-franklin-rajagopalan-chain/completely-regular.md), because no continuous real function separates its end from a certain closed set. It is [sequentially compact](../half-franklin-rajagopalan-chain/sequentially-compact.md) and [separable](../half-franklin-rajagopalan-chain/separable.md).

The cone [does not have countable tightness](../../theorems/uniform-cone-countable-tightness-reflection.md), because [$X$ does not](../half-franklin-rajagopalan-chain/countable-tightness.md). That is, some set has a point in its closure that is not in the closure of any countable subset of the set.

The space $X$ is [scattered](../half-franklin-rajagopalan-chain/scattered.md), hence [a Baire space](../../theorems/scattered-implies-baire.md) and [of second category](../../theorems/baire-nonempty-implies-second-category.md). So the cone is [of second category](../../theorems/uniform-cone-second-category.md).
