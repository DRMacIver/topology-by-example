---
name: "Uniform-height cone over the Fraga–Rodrigues Wallace semigroup"
construction:
  operator: uniform-cone
  args: [fraga-rodrigues-wallace-semigroup]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup"
  module: TopologyByExample.Spaces.FragaRodriguesWallace
forms:
  subject: "the uniform-height cone over the Fraga–Rodrigues Wallace semigroup"
---
## Definition

Let $X$ be the [Fraga–Rodrigues Wallace semigroup](../fraga-rodrigues-wallace-semigroup/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [countably compact](../../theorems/uniform-cone-countably-compact.md) and [separable](../../theorems/uniform-cone-separable.md), but [not Lindelöf](../../theorems/uniform-cone-lindelof.md) and [not weakly locally compact](../../theorems/uniform-cone-weakly-locally-compact.md). It is moreover [completely regular](../../theorems/uniform-cone-completely-regular.md), [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md).

The semigroup $X$ is [countably compact](../fraga-rodrigues-wallace-semigroup/countably-compact.md), [separable](../fraga-rodrigues-wallace-semigroup/separable.md), [completely regular](../fraga-rodrigues-wallace-semigroup/completely-regular.md) and [locally connected](../fraga-rodrigues-wallace-semigroup/locally-connected.md). It is [not weakly locally compact](../fraga-rodrigues-wallace-semigroup/weakly-locally-compact.md), so it is not compact. A [countably compact Lindelöf space is compact](../../theorems/lindelof-countably-compact-implies-compact.md), so $X$ is not Lindelöf. The cone over a space is weakly locally compact only when that space is compact, so the cone over $X$ is not.

Since $X$ is countably compact and regular, it is [a Baire space](../../theorems/countably-compact-regular-implies-baire.md), and hence [of second category](../../theorems/baire-nonempty-implies-second-category.md). Therefore the cone is [of second category](../../theorems/uniform-cone-second-category.md).
