---
name: 'Thin level cone over the product of the pathless circle limit and its diagonal quotient'
construction:
  operator: thin-level-cone
  args: [pathless-diagonal-quotient-product]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.PathlessQuotient.Space"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the product of the pathless circle limit and its diagonal quotient'
---
## Definition

Let $X$ be [the product of the pathless circle limit and its diagonal quotient](../pathless-diagonal-quotient-product/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is not [totally disconnected](../../theorems/totally-disconnected-implies-countable-dispersion-set.md), the cone is [not biconnected](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [Fréchet–Urysohn](../pathless-diagonal-quotient-product/frechet-urysohn.md) and [separable](../pathless-diagonal-quotient-product/separable.md) but not [first countable](../pathless-diagonal-quotient-product/first-countable.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md), [sequences](../../theorems/thin-level-cone-sequences.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties. For the Fréchet–Urysohn property this uses that $X$ has [countable strong fan tightness](../../theorems/core-compact-countable-tightness-strong-fan.md).

Finally, $X$ is [σ-compact](../../theorems/compact-implies-sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
