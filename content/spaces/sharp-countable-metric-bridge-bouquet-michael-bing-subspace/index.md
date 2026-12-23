---
name: "Sharp countable metric bridge bouquet over Michael's subspace of Bing's Example G"
construction:
  operator: sharp-countable-metric-bridge-bouquet
  args: [michael-bing-subspace]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "(TopologyByExample.LiphamSharp.nontrivial (A := ℕ) TopologyByExample.BingExampleG.Michael).to_nonempty"}
lean:
  type: "TopologyByExample.MetricBridge.SharpCountablePlain TopologyByExample.BingExampleG.Michael"
  module: TopologyByExample.Spaces.LiphamSharpWitnesses
forms:
  subject: "the sharp countable metric bridge bouquet over Michael's subspace of Bing's Example G"
---
## Definition

Let $X$ be [Michael's subspace of Bing's Example G](../michael-bing-subspace/index.md). The space is the [sharp countable metric bridge bouquet](../../operators/sharp-countable-metric-bridge-bouquet.md) $M_\omega^\sharp(X)$ over $X$. Its underlying set is obtained by attaching to each point of $X$ a copy of the [countable metric bridge tree](../countable-metric-bridge-tree/index.md) at a distinguished apex, and then identifying all the copies of each of the other apexes.

The topology is given by uniform neighbourhoods. A basic neighbourhood of a point $x\in X$ is given by an open set $V\ni x$ of $X$ and an open set $U$ of the tree containing the distinguished apex: it consists of $V$ and, in the copy attached to each point of $V$, the points of $U$ that are not apexes. A basic neighbourhood of any other apex $q$ is given by an open set $U\ni q$ of the tree: it consists of $q$ and, in every copy, the points of $U$ that are not apexes. The points of a copy that are not apexes have their neighbourhoods in that copy.

## Description

The space $X$ is [submetrizable](../michael-bing-subspace/submetrizable.md), hence Hausdorff, and it is [zero-dimensional](../michael-bing-subspace/zero-dimensional.md). So it is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and therefore [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md). It follows that the bouquet is [biconnected and has a countable dispersion set](../../theorems/sharp-countable-metric-bridge-bouquet-dispersion.md). That is, it is connected but cannot be partitioned into two connected subsets with at least two points each, and removing a suitable countable set leaves a totally disconnected space. Removing a single point is never enough, since the bouquet has [no dispersion point](../../theorems/sharp-countable-metric-bridge-bouquet-subspaces.md).

The bouquet is [perfectly normal](../../theorems/sharp-countable-metric-bridge-bouquet-separation.md) and [metacompact](../../theorems/sharp-countable-metric-bridge-bouquet-covering.md), because $X$ is [perfectly normal](../michael-bing-subspace/perfectly-normal.md) and [metacompact](../michael-bing-subspace/metacompact.md). It is nevertheless [not paracompact](../../theorems/sharp-countable-metric-bridge-bouquet-symmetry.md). Indeed $X$ is normal but [not fully T₄](../michael-bing-subspace/fully-t4.md), so it is not paracompact, since [normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md).

The bouquet is [not first countable](../../theorems/sharp-countable-metric-bridge-bouquet-convergence.md), because [$X$ is not](../michael-bing-subspace/first-countable.md). Since $X$ has [cardinality $2^{\mathfrak c}$](../michael-bing-subspace/cardinality-2-to-c.md), the bouquet has [cardinality $2^{\mathfrak c}$](../../theorems/sharp-countable-metric-bridge-bouquet-size.md) as well.
