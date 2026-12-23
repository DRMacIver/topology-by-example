---
name: 'Thin level cone over the countable power of an uncountable discrete space'
construction:
  operator: thin-level-cone
  args: [baire-metric-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (ℕ → WithDiscreteTopology ℝ)"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the countable power of an uncountable discrete space'
---
## Definition

Let $X$ be [the countable power of an uncountable discrete space](../baire-metric-c/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/countable-power-urysohn.md) and [semiregular](../../theorems/countable-power-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [first countable](../../theorems/countable-power-first-countable.md) but neither [second countable](../../theorems/countable-power-second-countable.md) nor [separable](../../theorems/countable-power-separable.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties. It does not satisfy the [countable chain condition](../../theorems/thin-level-cone-density.md), as this fails for $X$.

Finally, $X$ is [metacompact](../../theorems/paracompact-implies-metacompact.md) but not [Lindelöf](../../theorems/countable-power-lindelof.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
