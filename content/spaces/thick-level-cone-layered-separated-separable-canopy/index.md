---
name: "Thick level cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound"
construction:
  operator: thick-level-cone
  args: [layered-separated-separable-canopy]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThickLevels (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Canopy Unit)))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thick level cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound](../layered-separated-separable-canopy/index.md). The space is the [thick level cone](../../operators/thick-level-cone.md) $\Lambda^+(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thick-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). Because $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thick-level-cone-dispersion.md). Since $X$ is [Urysohn](../../theorems/totally-separated-implies-urysohn.md) and [semiregular](../../families/layered-topologies/values/semiregular.md), the cone is [Urysohn](../../theorems/thick-level-cone-separation.md) and [semiregular](../../theorems/thick-level-cone-separation.md), but it is [not regular](../../theorems/thick-level-cone-not-regular.md).

The space $X$ is [separable](../../families/layered-topologies/values/separable.md) but [not countably tight](../../families/layered-topologies/values/countable-tightness.md), and the same holds for the cone: it has a [countable dense subset](../../theorems/thick-level-cone-density.md), and it [does not have countable tightness](../../theorems/thick-level-cone-bases.md). As $X$ is [not countably metacompact](../../families/layered-topologies/values/countably-metacompact.md), neither is [the cone](../../theorems/thick-level-cone-coverings.md). Both $X$ and the cone are of the second category: this is a property of [$X$](../../families/layered-topologies/values/second-category.md) which passes to [the cone](../../theorems/thick-level-cone-category.md).
