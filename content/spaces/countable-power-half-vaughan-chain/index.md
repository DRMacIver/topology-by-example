---
name: "Countable power of the upper half of the Jones chain of Vaughan's space"
construction:
  operator: countable-power
  args: [half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the countable power of the upper half of the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [countable power](../../operators/countable-power.md) $X^{\mathbb N}$, the set of sequences in $X$ with the product topology.

## Description

The power is [regular](../../theorems/countable-power-regular.md) and [totally separated](../../theorems/countable-power-totally-separated.md), but [not completely regular](../../theorems/countable-power-completely-regular.md). Each of these properties holds for $X^{\mathbb N}$ exactly when it holds for $X$, and $X$ is [regular](../half-vaughan-chain/regular.md) and [totally separated](../half-vaughan-chain/totally-separated.md) but [not completely regular](../half-vaughan-chain/completely-regular.md).

The space $X$ is also [first countable](../half-vaughan-chain/first-countable.md) and [sequentially compact](../half-vaughan-chain/sequentially-compact.md). Both properties survive the passage to a countable power, so $X^{\mathbb N}$ is [first countable](../../theorems/countable-power-first-countable.md) and [sequentially compact](../../theorems/countable-power-sequentially-compact.md). It [does not satisfy the countable chain condition](../../theorems/countable-power-countable-chain-condition.md), because [$X$ does not](../half-vaughan-chain/countable-chain-condition.md).

One property of $X$ is lost. The space $X$ is [scattered](../half-vaughan-chain/scattered.md), but a countable power is scattered only when the original space has at most one point. Since $X$ has more than one point, $X^{\mathbb N}$ is [not scattered](../../theorems/countable-power-scattered.md).
