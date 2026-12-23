---
name: "Thin level cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound"
construction:
  operator: thin-level-cone
  args: [layered-separated-separable-canopy]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Canopy Unit)))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thin level cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound](../layered-separated-separable-canopy/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). Because $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md). Since $X$ is [Urysohn](../../theorems/totally-separated-implies-urysohn.md) and [semiregular](../../families/layered-topologies/values/semiregular.md), the cone is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), but it is [not regular](../../theorems/thin-level-cone-not-regular.md).

The space $X$ is [separable](../../families/layered-topologies/values/separable.md) but [not countably tight](../../families/layered-topologies/values/countable-tightness.md), and the same holds for the cone: it has a [countable dense subset](../../theorems/thin-level-cone-density.md), and it [does not have countable tightness](../../theorems/thin-level-cone-bases.md). As $X$ is [not countably metacompact](../../families/layered-topologies/values/countably-metacompact.md), neither is [the cone](../../theorems/thin-level-cone-coverings.md). The cone is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md), although $X$ is [of the second category](../../families/layered-topologies/values/second-category.md).
