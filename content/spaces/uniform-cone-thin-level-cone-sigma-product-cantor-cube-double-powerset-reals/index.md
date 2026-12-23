---
name: 'Uniform-height cone over the thin level cone over the $\sigma$-product of the Cantor cube $2^{\mathcal P(\mathcal P(\mathbb R))}$'
construction:
  operator: uniform-cone
  args: [thin-level-cone-sigma-product-cantor-cube-double-powerset-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.LevelCone TopologyByExample.ThinLevels (TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.SigmaProduct (Set (Set ℝ))))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the uniform-height cone over the thin level cone over the $\sigma$-product of the Cantor cube $2^{\mathcal P(\mathcal P(\mathbb R))}$'
---
## Definition

Let $X$ be [the $\sigma$-product of the Cantor cube $2^{\mathcal P(\mathcal P(\mathbb R))}$](../sigma-product-cantor-cube-double-powerset-reals/index.md), and let $Y$ be the [thin level cone](../thin-level-cone-sigma-product-cantor-cube-double-powerset-reals/index.md) $\Lambda(X)$ over $X$. The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(Y)$: the product $Y\times(0,1]$ with a further point $v$, whose neighbourhoods contain all points of sufficiently small height.

## Description

The space $C_u(Y)$ is [path connected](../../theorems/uniform-cone-path-connected.md) and hence not totally path disconnected. It is [Hausdorff](../../theorems/uniform-cone-t2.md), because [$Y$ is](../../theorems/thin-level-cone-separation.md). The space $Y$ is [not regular](../../theorems/thin-level-cone-not-regular.md), and so [$C_u(Y)$ is not regular](../../theorems/uniform-cone-regular-reflection.md). It is not locally connected either, because [this would pass to $Y$](../../theorems/uniform-cone-locally-connected-reflection.md), and $Y$ is [not locally connected](../../theorems/thin-level-cone-local-connectedness.md).
