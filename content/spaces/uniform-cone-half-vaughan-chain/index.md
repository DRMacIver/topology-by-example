---
name: "Uniform-height cone over the upper half of the Jones chain of Vaughan's space"
construction:
  operator: uniform-cone
  args: [half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the uniform-height cone over the upper half of the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md), [first countable](../../theorems/uniform-cone-first-countable.md) and [sequentially compact](../../theorems/uniform-cone-sequentially-compact.md). It is [regular](../../theorems/uniform-cone-regular.md) and [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), but [not completely regular](../../theorems/uniform-cone-completely-regular.md).

Apart from path connectedness, which every cone has, these properties come from $X$. The half chain is [first countable](../half-vaughan-chain/first-countable.md) and [sequentially compact](../half-vaughan-chain/sequentially-compact.md). It is [regular](../half-vaughan-chain/regular.md) and [totally separated](../half-vaughan-chain/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [not completely regular](../half-vaughan-chain/completely-regular.md), because no continuous real function separates its end from a certain closed set.

The cone [does not satisfy the countable chain condition](../../theorems/uniform-cone-countable-chain-condition.md), because [$X$ does not](../half-vaughan-chain/countable-chain-condition.md). The space $X$ is [scattered](../half-vaughan-chain/scattered.md), hence [a Baire space](../../theorems/scattered-implies-baire.md) and [of second category](../../theorems/baire-nonempty-implies-second-category.md). So the cone is [of second category](../../theorems/uniform-cone-second-category.md).
