---
name: 'Thin level cone over the Sorgenfrey line'
construction:
  operator: thin-level-cone
  args: [sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.SorgenfreyLine"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the Sorgenfrey line'
---
## Definition

Let $X$ be [the Sorgenfrey line](../sorgenfrey-line/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [first countable](../sorgenfrey-line/first-countable.md) and [separable](../sorgenfrey-line/separable.md) but not [second countable](../sorgenfrey-line/second-countable.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties.

Finally, $X$ is [Lindelöf](../sorgenfrey-line/lindelof.md) but not [σ-compact](../sorgenfrey-line/sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
