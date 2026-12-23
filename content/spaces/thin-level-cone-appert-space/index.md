---
name: 'Thin level cone over Appert space'
construction:
  operator: thin-level-cone
  args: [appert-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by have : Nonempty (TopologyByExample.Appert) := (by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)); infer_instance"}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.Appert"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over Appert space'
---
## Definition

Let $X$ be [Appert space](../appert-space/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/totally-separated-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [countably tight](../../theorems/hereditarily-separable-implies-countable-tightness.md) and [separable](../../theorems/countable-implies-separable.md) but not [sequential](../../theorems/sequential-no-injective-convergent-sequence-implies-alexandrov.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md), [sequences](../../theorems/thin-level-cone-sequences.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties.

Finally, $X$ is [σ-compact](../../theorems/countable-implies-sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md). Since $X$ is [countable](../appert-space/countable.md), so is [the cone](../../theorems/thin-level-cone-cardinality.md).
