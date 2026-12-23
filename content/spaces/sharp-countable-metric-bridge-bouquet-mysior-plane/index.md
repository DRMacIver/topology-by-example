---
name: "Sharp countable metric bridge bouquet over the Mysior plane"
construction:
  operator: sharp-countable-metric-bridge-bouquet
  args: [mysior-plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "(TopologyByExample.LiphamSharp.nontrivial (A := ℕ) TopologyByExample.MysiorPlane).to_nonempty"}
lean:
  type: "TopologyByExample.MetricBridge.SharpCountablePlain TopologyByExample.MysiorPlane"
  module: TopologyByExample.Spaces.LiphamSharpWitnesses
forms:
  subject: "the sharp countable metric bridge bouquet over the Mysior plane"
---
## Definition

Let $X$ be the [Mysior plane](../mysior-plane/index.md). The space is the [sharp countable metric bridge bouquet](../../operators/sharp-countable-metric-bridge-bouquet.md) $M_\omega^\sharp(X)$ over $X$. Its underlying set is obtained by attaching to each point of $X$ a copy of the [countable metric bridge tree](../countable-metric-bridge-tree/index.md) at a distinguished apex, and then identifying all the copies of each of the other apexes.

The topology is given by uniform neighbourhoods. A basic neighbourhood of a point $x\in X$ is given by an open set $V\ni x$ of $X$ and an open set $U$ of the tree containing the distinguished apex: it consists of $V$ and, in the copy attached to each point of $V$, the points of $U$ that are not apexes. A basic neighbourhood of any other apex $q$ is given by an open set $U\ni q$ of the tree: it consists of $q$ and, in every copy, the points of $U$ that are not apexes. The points of a copy that are not apexes have their neighbourhoods in that copy.

## Description

The Mysior plane $X$ is [zero-dimensional](../mysior-plane/zero-dimensional.md) and [T₁](../mysior-plane/t1.md). So it is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and therefore [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md). It follows that the bouquet is [biconnected and has a countable dispersion set](../../theorems/sharp-countable-metric-bridge-bouquet-dispersion.md). That is, it is connected but cannot be partitioned into two connected subsets with at least two points each, and removing a suitable countable set leaves a totally disconnected space. Removing a single point is never enough, since the bouquet has [no dispersion point](../../theorems/sharp-countable-metric-bridge-bouquet-subspaces.md).

The bouquet is [completely regular but not normal](../../theorems/sharp-countable-metric-bridge-bouquet-symmetry.md). Indeed $X$ is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md), being zero-dimensional, and it is [not normal](../mysior-plane/normal.md). The bouquet is also [metacompact but not countably paracompact](../../theorems/sharp-countable-metric-bridge-bouquet-covering.md), because $X$ is [metacompact](../mysior-plane/metacompact.md) and [not countably paracompact](../mysior-plane/countably-paracompact.md).

The bouquet is [first countable](../../theorems/sharp-countable-metric-bridge-bouquet-convergence.md), because [$X$ is](../mysior-plane/first-countable.md), and it has [cardinality $\mathfrak c$](../../theorems/sharp-countable-metric-bridge-bouquet-size.md), because [$X$ has](../mysior-plane/cardinality-c.md). It [does not satisfy the countable chain condition](../../theorems/sharp-countable-metric-bridge-bouquet-chains.md).
