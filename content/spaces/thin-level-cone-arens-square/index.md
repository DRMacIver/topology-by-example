---
name: 'Thin level cone over the Arens square'
construction:
  operator: thin-level-cone
  args: [arens-square]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by have : Nonempty (TopologyByExample.ArensSquare) := (⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩); infer_instance"}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.ArensSquare"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the Arens square'
---
## Definition

Let $X$ be [the Arens square](../arens-square/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../arens-square/totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Hausdorff](../arens-square/t2.md) and [semiregular](../arens-square/semiregular.md) but not [Urysohn](../arens-square/urysohn.md), and [the same holds for the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [second countable](../arens-square/second-countable.md), and so is [the cone](../../theorems/thin-level-cone-bases.md).

Finally, $X$ is [σ-compact](../../theorems/countable-implies-sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md). Since $X$ is [countable](../arens-square/countable.md), so is [the cone](../../theorems/thin-level-cone-cardinality.md).
