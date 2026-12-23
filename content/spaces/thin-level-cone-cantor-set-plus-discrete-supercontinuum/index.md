---
name: 'Thin level cone over the disjoint union of the Cantor set and the discrete double power set of the reals'
construction:
  operator: thin-level-cone
  args: [cantor-set-plus-discrete-supercontinuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels ((ℕ → Bool) ⊕ TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum)"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the disjoint union of the Cantor set and the discrete double power set of the reals'
---
## Definition

Let $X$ be [the disjoint union of the Cantor set and the discrete double power set of the reals](../cantor-set-plus-discrete-supercontinuum/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/sum-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/sum-urysohn.md) and [semiregular](../../theorems/sum-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [first countable](../../theorems/sum-first-countable.md) but neither [second countable](../../theorems/sum-second-countable.md) nor [separable](../../theorems/sum-separable.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties. It does not satisfy the [countable chain condition](../../theorems/thin-level-cone-density.md), as this fails for $X$.

Finally, $X$ is [metacompact](../../theorems/sum-metacompact.md) but not [Lindelöf](../../theorems/sum-lindelof.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
