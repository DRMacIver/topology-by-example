---
name: 'Thick level cone over the Baire space $\mathbb{N}^{\mathbb{N}}$'
construction:
  operator: thick-level-cone
  args: [baire-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThickLevels (ℕ → ℕ)"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thick level cone over the Baire space $\mathbb{N}^{\mathbb{N}}$'
---
## Definition

Let $X$ be [the Baire space $\mathbb{N}^{\mathbb{N}}$](../baire-space/index.md). The space is the [thick level cone](../../operators/thick-level-cone.md) $\Lambda^+(X)$ over $X$. It consists of an apex and the product of $X$ with a space $S^+$. The points of $S^+$ are the sequences of natural numbers. A sequence has level $m+1$ if it has the eventual value $m$, and level $0$ if it is not eventually constant. A neighbourhood of a point of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda^+(X)$ is [strongly connected](../../theorems/thick-level-cone-strongly-connected.md) but neither [regular](../../theorems/thick-level-cone-not-regular.md) nor [locally connected](../../theorems/thick-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thick-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/countable-power-urysohn.md) and [semiregular](../../theorems/countable-power-semiregular.md), and so is [the cone](../../theorems/thick-level-cone-separation.md). Moreover, $X$ is [second countable](../../theorems/countable-power-second-countable.md), and so is [the cone](../../theorems/thick-level-cone-bases.md).

Finally, $X$ is of the [second category](../../theorems/baire-nonempty-implies-second-category.md), and so is [the cone](../../theorems/thick-level-cone-category.md). The cone is [metacompact](../../theorems/thick-level-cone-coverings.md), because $X$ is [metrizable](../../theorems/countable-power-metrizable.md), but it is [not σ-compact](../../theorems/thick-level-cone-coverings.md).
