---
name: 'Thin level cone over the one-point compactification of the rational sequence topology'
construction:
  operator: thin-level-cone
  args: [rational-sequence-compactification]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (OnePoint TopologyByExample.RationalSequence)"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the one-point compactification of the rational sequence topology'
---
## Definition

Let $X$ be [the one-point compactification of the rational sequence topology](../rational-sequence-compactification/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/one-point-compactification-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [Fréchet–Urysohn](../rational-sequence-compactification/frechet-urysohn.md) and [separable](../../theorems/one-point-compactification-separable.md) but not [first countable](../rational-sequence-compactification/first-countable.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md), [sequences](../../theorems/thin-level-cone-sequences.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties. For the Fréchet–Urysohn property this uses that $X$ has [countable strong fan tightness](../../theorems/frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).

Finally, $X$ is [σ-compact](../../theorems/compact-implies-sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
