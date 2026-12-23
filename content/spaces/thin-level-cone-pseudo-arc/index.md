---
name: "Thin level cone over the pseudo-arc"
construction:
  operator: thin-level-cone
  args: [pseudo-arc]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.PseudoArcConstruction.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the thin level cone over the pseudo-arc"
---
## Definition

Let $X$ be the [pseudo-arc](../pseudo-arc/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. It is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), because $X$ is [metrizable](../pseudo-arc/metrizable.md) and hence [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md). Although $X$ is [compact](../pseudo-arc/compact.md) and [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md), the cone is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), [not regular](../../theorems/thin-level-cone-not-regular.md) and [not countably paracompact](../../theorems/thin-level-cone-not-countably-paracompact.md).

As $X$ is compact, the cone is [σ-compact](../../theorems/thin-level-cone-coverings.md) and [metacompact](../../theorems/thin-level-cone-coverings.md). It is also [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md) but [not countably compact](../../theorems/thin-level-cone-compactness.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md). It is [second countable](../../theorems/thin-level-cone-bases.md), because [$X$ is](../pseudo-arc/second-countable.md).

The cone is [connected](../../theorems/strongly-connected-implies-connected.md) but [not locally connected](../../theorems/thin-level-cone-local-connectedness.md). Every path in it is [constant](../../theorems/thin-level-cone-totally-path-disconnected.md), because [every path in $X$ is](../pseudo-arc/totally-path-disconnected.md). No countable set has a totally disconnected complement [in $X$](../pseudo-arc/has-countable-dispersion-set.md), and the same is true [in the cone](../../theorems/thin-level-cone-dispersion.md).
