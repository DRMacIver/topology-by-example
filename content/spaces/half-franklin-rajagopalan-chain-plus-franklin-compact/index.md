---
name: "Sum of the upper half of the Jones chain of the Franklin–Rajagopalan plank and Franklin's compactum"
construction:
  operator: sum
  args: [half-franklin-rajagopalan-chain, franklin-compact]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.HalfFranklinRajagopalanChain ⊕ TopologyByExample.FranklinCompact.Space"
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: "the disjoint sum of the upper half of the Jones chain of the Franklin–Rajagopalan plank and Franklin's compactum"
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md), and let $Y$ be [Franklin's compactum](../franklin-compact/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The sum is [regular](../../theorems/sum-regular.md) and [totally separated](../../theorems/sum-totally-separated.md), but [not completely regular](../../theorems/sum-completely-regular.md). It is also [sequentially compact](../../theorems/sum-sequentially-compact.md), [separable](../../theorems/sum-separable.md) and [scattered](../../theorems/sum-scattered.md), but [does not have countable tightness](../../theorems/sum-countable-tightness.md).

The half chain $X$ is [regular](../half-franklin-rajagopalan-chain/regular.md), [totally separated](../half-franklin-rajagopalan-chain/totally-separated.md), [sequentially compact](../half-franklin-rajagopalan-chain/sequentially-compact.md), [separable](../half-franklin-rajagopalan-chain/separable.md) and [scattered](../half-franklin-rajagopalan-chain/scattered.md). It is [not completely regular](../half-franklin-rajagopalan-chain/completely-regular.md), because no continuous real function separates its end from a certain closed set, and it [fails to have countable tightness](../half-franklin-rajagopalan-chain/countable-tightness.md).

The space $Y$ is [compact](../franklin-compact/compact.md), [Hausdorff](../franklin-compact/t2.md), [separable](../franklin-compact/separable.md) and [scattered](../franklin-compact/scattered.md). So it is regular and [sequentially compact](../../theorems/compact-scattered-implies-sequentially-compact.md). Being [paracompact](../../theorems/compact-implies-paracompact.md) too, it is [zero-dimensional](../../theorems/paracompact-t2-scattered-implies-zero-dimensional.md), and hence [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md). It is [sequential](../franklin-compact/sequential.md) but [not Fréchet–Urysohn](../franklin-compact/frechet-urysohn.md).
