---
name: "Sharp countable metric bridge bouquet over Vaughan's space"
construction:
  operator: sharp-countable-metric-bridge-bouquet
  args: [vaughan-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "(TopologyByExample.LiphamSharp.nontrivial (A := ℕ) TopologyByExample.VaughanSpace).to_nonempty"}
lean:
  type: "TopologyByExample.MetricBridge.SharpCountablePlain TopologyByExample.VaughanSpace"
  module: TopologyByExample.Spaces.LiphamSharpWitnesses
forms:
  subject: "the sharp countable metric bridge bouquet over Vaughan's space"
---
## Definition

Let $X$ be [Vaughan's space](../vaughan-space/index.md). The space is the [sharp countable metric bridge bouquet](../../operators/sharp-countable-metric-bridge-bouquet.md) $M_\omega^\sharp(X)$ over $X$. Its underlying set is obtained by attaching to each point of $X$ a copy of the [countable metric bridge tree](../countable-metric-bridge-tree/index.md) at a distinguished apex, and then identifying all the copies of each of the other apexes.

The topology is given by uniform neighbourhoods. A basic neighbourhood of a point $x\in X$ is given by an open set $V\ni x$ of $X$ and an open set $U$ of the tree containing the distinguished apex: it consists of $V$ and, in the copy attached to each point of $V$, the points of $U$ that are not apexes. A basic neighbourhood of any other apex $q$ is given by an open set $U\ni q$ of the tree: it consists of $q$ and, in every copy, the points of $U$ that are not apexes. The points of a copy that are not apexes have their neighbourhoods in that copy.

## Description

Vaughan's space $X$ is [zero-dimensional](../vaughan-space/zero-dimensional.md) and [T₀](../vaughan-space/t0.md). So it is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and therefore Hausdorff and [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md). It follows that the bouquet is [biconnected and has a countable dispersion set](../../theorems/sharp-countable-metric-bridge-bouquet-dispersion.md). That is, it is connected but cannot be partitioned into two connected subsets with at least two points each, and removing a suitable countable set leaves a totally disconnected space. Removing a single point is never enough, since the bouquet has [no dispersion point](../../theorems/sharp-countable-metric-bridge-bouquet-subspaces.md).

The bouquet is [completely regular but not normal](../../theorems/sharp-countable-metric-bridge-bouquet-symmetry.md), because $X$ is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md) and [not normal](../vaughan-space/normal.md). It is [first countable](../../theorems/sharp-countable-metric-bridge-bouquet-convergence.md), because [$X$ is](../vaughan-space/first-countable.md).

The bouquet is [countably paracompact but not metacompact](../../theorems/sharp-countable-metric-bridge-bouquet-covering.md). Indeed $X$ is [ω-bounded](../vaughan-space/omega-bounded.md), hence [countably compact](../../theorems/omega-bounded-implies-countably-compact.md) and [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md). It is not compact, since [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md), and so it is not metacompact, since [metacompact countably compact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md). Although $X$ is countably compact, the bouquet is [not even pseudocompact](../../theorems/sharp-countable-metric-bridge-bouquet-chains.md).
