---
name: "Thin level cone over the layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it"
construction:
  operator: thin-level-cone
  args: [layered-dispersion-ccc-rooted-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.MeasureAlgebraStoneSpace.Space false (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thin level cone over the layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it"
---
## Definition

Let $X$ be the [layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it](../layered-dispersion-ccc-rooted-trees/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). Since $X$ has a [dispersion point](../../families/layered-topologies/values/has-dispersion-point.md), every path in $X$ is [constant](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md), and the same is true of [the cone](../../theorems/thin-level-cone-totally-path-disconnected.md). Since $X$ is [Urysohn](../../theorems/functionally-hausdorff-implies-urysohn.md) and [semiregular](../../families/layered-topologies/values/semiregular.md), the cone is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), but it is [not regular](../../theorems/thin-level-cone-not-regular.md).

The space $X$ satisfies the [countable chain condition](../../families/layered-topologies/values/countable-chain-condition.md) but is neither [separable](../../families/layered-topologies/values/not-separable.md) nor [countably tight](../../families/layered-topologies/values/countable-tightness.md). So the cone satisfies the [countable chain condition](../../theorems/thin-level-cone-density.md) but is neither [separable](../../theorems/thin-level-cone-density.md) nor [countably tight](../../theorems/thin-level-cone-bases.md). The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md), hence [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), but [not metacompact](../../families/layered-topologies/values/metacompact.md), and so the cone is [countably metacompact](../../theorems/thin-level-cone-coverings.md) but [not metacompact](../../theorems/thin-level-cone-coverings.md). It is [not countably compact](../../theorems/thin-level-cone-compactness.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md).
