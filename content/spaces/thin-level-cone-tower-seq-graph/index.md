---
name: 'Thin level cone over the dense graph on the sequentially approached tower compactum'
construction:
  operator: thin-level-cone
  args: [tower-seq-graph]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.TowerSeqGraph.Space"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: 'the thin level cone over the dense graph on the sequentially approached tower compactum'
---
## Definition

Let $X$ be [the dense graph on the sequentially approached tower compactum](../tower-seq-graph/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$. It consists of an apex and the product of $X$ with the countable space $S$ of all eventually constant sequences of natural numbers. The eventual value of a sequence is its level. A neighbourhood of a point of $S$ of even level needs to contain only nearby points of the same level, and one of a point of odd level nearby points of the same and the two adjacent levels. A neighbourhood of the apex contains all points above some level.

## Description

The space $\Lambda(X)$ is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md) but neither [regular](../../theorems/thin-level-cone-not-regular.md) nor [locally connected](../../theorems/thin-level-cone-local-connectedness.md). Since $X$ is not [totally disconnected](../../theorems/connected-totally-disconnected-implies-discrete.md), the cone is [not biconnected](../../theorems/thin-level-cone-dispersion.md).

The space $X$ is [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), and so is [the cone](../../theorems/thin-level-cone-separation.md). Moreover, $X$ is [separable](../tower-seq-graph/separable.md) but not [countably tight](../tower-seq-graph/countable-tightness.md), and by the theorems on [bases](../../theorems/thin-level-cone-bases.md) and [density](../../theorems/thin-level-cone-density.md) the cone has the same properties.

Finally, $X$ is [σ-compact](../tower-seq-graph/sigma-compact.md), and [the same is true of the cone](../../theorems/thin-level-cone-coverings.md). The cone is [meagre in itself](../../theorems/thin-level-cone-category.md).
