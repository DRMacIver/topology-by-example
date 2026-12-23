---
name: "Thin level cone over the closed initial ordinal of $\\mathfrak c$"
construction:
  operator: thin-level-cone
  args: [closed-ordinal-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (OnePoint (TopologyByExample.InitialOrdinal Cardinal.continuum))"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the thin level cone over the closed initial ordinal of $\\mathfrak c$"
---
## Definition

Let $X$ be the [closed initial ordinal of $\mathfrak c$](../closed-ordinal-continuum/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X)$ over $X$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. It is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), because $X$ is a [compact](../../theorems/one-point-compactification-compact.md) Hausdorff space and hence [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md). Although $X$ is compact and [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md), the cone is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), [not regular](../../theorems/thin-level-cone-not-regular.md) and [not countably paracompact](../../theorems/thin-level-cone-not-countably-paracompact.md).

As $X$ is compact, the cone is [σ-compact](../../theorems/thin-level-cone-coverings.md) and [metacompact](../../theorems/thin-level-cone-coverings.md). It is also [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md) but [not countably compact](../../theorems/thin-level-cone-compactness.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md). The space $X$ is an [ordinal space](../../theorems/one-point-compactification-ordinal-space.md), hence [linearly orderable](../../theorems/ordinal-space-implies-linearly-orderable.md). It is the one-point compactification of a space that is [not Lindelöf](../initial-ordinal-continuum/lindelof.md), so it is [not first countable](../../theorems/one-point-compactification-not-first-countable.md), and hence [not countably tight](../../theorems/linearly-orderable-countable-tightness-implies-first-countable.md). It does not satisfy the countable chain condition either, since its uncountably many successor ordinals are isolated points. So the cone is [not countably tight](../../theorems/thin-level-cone-bases.md) and [does not satisfy the countable chain condition](../../theorems/thin-level-cone-density.md). It has [cardinality $\mathfrak c$](../../theorems/thin-level-cone-cardinality.md), as [$X$ has](../../theorems/one-point-compactification-cardinality-c.md).

The cone is [connected](../../theorems/strongly-connected-implies-connected.md). As $X$ is [scattered](../../theorems/ordinal-space-implies-scattered.md) and hence [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md), the apex is a [dispersion point](../../theorems/thin-level-cone-dispersion.md) of the cone, and every path in the cone is [constant](../../theorems/thin-level-cone-totally-path-disconnected.md).
