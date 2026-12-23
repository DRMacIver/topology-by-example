---
name: "Thin level cone over the $\\Sigma$-power of the group with two elements with index set $\\mathcal P(\\mathcal P(\\mathbb R))$"
construction:
  operator: thin-level-cone
  args: [sigma-power-two-point-group-large]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (↥(TopologyByExample.sigmaProduct (Set (Set ℝ)) (Multiplicative (ZMod 2))))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thin level cone over the $\\Sigma$-power of the group with two elements with index set $\\mathcal P(\\mathcal P(\\mathbb R))$"
---
## Definition

Let $X$ be the [$\Sigma$-power of the group with two elements with index set $\mathcal P(\mathcal P(\mathbb R))$](../sigma-power-two-point-group-large/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). Because $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md). Since $X$ is [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md), the cone is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), but it is [not regular](../../theorems/thin-level-cone-not-regular.md).

The space $X$ satisfies the [countable chain condition](../../families/sigma-powers/values/countable-chain-condition.md) but is [not separable](../../families/sigma-powers/values/separable.md), and it has [countable tightness](../../theorems/sequential-implies-countable-tightness.md) but is [not first countable](../../families/sigma-powers/values/first-countable.md). So the cone satisfies the [countable chain condition](../../theorems/thin-level-cone-density.md) but is [not separable](../../theorems/thin-level-cone-density.md), and it has [countable tightness](../../theorems/thin-level-cone-bases.md) but is [not first countable](../../theorems/thin-level-cone-bases.md). Since $X$ has [more than $2^{\mathfrak c}$ points](../../families/sigma-powers/values/cardinality-large.md), so has [the cone](../../theorems/thin-level-cone-cardinality.md).

The space $X$ is [countably compact](../../families/sigma-powers/values/countably-compact.md) but [not compact](../../families/sigma-powers/values/compact.md). Hence it is [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), but [not metacompact](../../theorems/metacompact-countably-compact-implies-compact.md), and so the cone is [countably metacompact](../../theorems/thin-level-cone-coverings.md) but [not metacompact](../../theorems/thin-level-cone-coverings.md). It is [not countably compact](../../theorems/thin-level-cone-compactness.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md).
