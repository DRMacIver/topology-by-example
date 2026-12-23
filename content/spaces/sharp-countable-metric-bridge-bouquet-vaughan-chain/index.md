---
name: "Sharp countable metric bridge bouquet over the Jones chain of Vaughan's space"
construction:
  operator: sharp-countable-metric-bridge-bouquet
  args: [vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "(TopologyByExample.LiphamSharp.nontrivial (A := ℕ) TopologyByExample.VaughanChain).to_nonempty"}
lean:
  type: "TopologyByExample.MetricBridge.SharpCountablePlain TopologyByExample.VaughanChain"
  module: TopologyByExample.Spaces.LiphamSharpWitnesses
forms:
  subject: "the sharp countable metric bridge bouquet over the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [sharp countable metric bridge bouquet](../../operators/sharp-countable-metric-bridge-bouquet.md) $M_\omega^\sharp(X)$ over $X$.

## Description

The chain $X$ is [totally disconnected](../vaughan-chain/totally-disconnected.md), so the bouquet is [biconnected and has a countable dispersion set](../../theorems/sharp-countable-metric-bridge-bouquet-dispersion.md). It has [no dispersion point](../../theorems/sharp-countable-metric-bridge-bouquet-subspaces.md). It has [cardinality $\mathfrak c$](../../theorems/sharp-countable-metric-bridge-bouquet-size.md), because $X$ has [cardinality at most $\mathfrak c$](../vaughan-chain/cardinality-at-most-c.md).

The chain $X$ is [sequentially compact](../vaughan-chain/sequentially-compact.md) and hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md) and [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md). It is also [first countable](../vaughan-chain/first-countable.md). So the bouquet is [first countable](../../theorems/sharp-countable-metric-bridge-bouquet-convergence.md) and [countably paracompact](../../theorems/sharp-countable-metric-bridge-bouquet-covering.md). The chain $X$ is [T₁](../vaughan-chain/t1.md) and [regular](../vaughan-chain/regular.md), hence Hausdorff. So the bouquet is [Hausdorff](../../theorems/sharp-countable-metric-bridge-bouquet-separation.md), and therefore also [regular](../../theorems/r1-first-countable-countably-paracompact-implies-regular.md).

The chain $X$ is [not functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md), and therefore [neither is the bouquet](../../theorems/sharp-countable-metric-bridge-bouquet-functional-separation.md). In particular the bouquet is a regular space that is not completely regular, since [completely regular Hausdorff spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md).
