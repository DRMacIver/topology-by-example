---
name: 'Thin level cone over the disjoint union of the product of the Cantor set with the discrete natural numbers and four real lines'
construction:
  operator: thin-level-cone
  args: [cantor-set-times-naturals-plus-four-real-lines]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (((ℕ → Bool) × ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the disjoint union of the product of the Cantor set with the discrete natural numbers and four real lines'
---
## Definition

Let $X$ be [the disjoint union of the product of the Cantor set with the discrete natural numbers and four real lines](../cantor-set-times-naturals-plus-four-real-lines/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is not [totally disconnected](../../theorems/sum-totally-disconnected.md), the cone is [not biconnected](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/sum-urysohn.md) and [semiregular](../../theorems/sum-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [second countable](../../theorems/sum-second-countable.md), and so is [the cone](../../theorems/thin-level-cone-bases.md).

Finally, $X$ is [σ-compact](../../theorems/sum-sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
