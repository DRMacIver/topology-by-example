---
name: "Sum of the Jones chain of the Franklin–Rajagopalan plank and Franklin's compactum"
construction:
  operator: sum
  args: [franklin-rajagopalan-chain, franklin-compact]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FranklinRajagopalanChain ⊕ TopologyByExample.FranklinCompact.Space"
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: "the disjoint sum of the Jones chain of the Franklin–Rajagopalan plank and Franklin's compactum"
---
## Definition

Let $X$ be the [Jones chain of the Franklin–Rajagopalan plank](../franklin-rajagopalan-chain/index.md), and let $Y$ be [Franklin's compactum](../franklin-compact/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The sum is [regular](../../theorems/sum-regular.md), [sequentially compact](../../theorems/sum-sequentially-compact.md), [separable](../../theorems/sum-separable.md) and [scattered](../../theorems/sum-scattered.md), but it is [not functionally Hausdorff](../../theorems/sum-functionally-hausdorff.md) and [does not have countable tightness](../../theorems/sum-countable-tightness.md).

Both failures come from the chain $X$. It is [regular](../franklin-rajagopalan-chain/regular.md), [sequentially compact](../franklin-rajagopalan-chain/sequentially-compact.md), [separable](../franklin-rajagopalan-chain/separable.md) and [scattered](../franklin-rajagopalan-chain/scattered.md). However, every continuous real function on $X$ takes the same value at its two ends, so $X$ is [not functionally Hausdorff](../franklin-rajagopalan-chain/functionally-hausdorff.md). It also [fails to have countable tightness](../franklin-rajagopalan-chain/countable-tightness.md).

The space $Y$ is [compact](../franklin-compact/compact.md) and [Hausdorff](../franklin-compact/t2.md), hence regular, and it is [separable](../franklin-compact/separable.md) and [scattered](../franklin-compact/scattered.md). It is sequentially compact, since [compact scattered spaces are sequentially compact](../../theorems/compact-scattered-implies-sequentially-compact.md). It is [sequential](../franklin-compact/sequential.md) but [not Fréchet–Urysohn](../franklin-compact/frechet-urysohn.md). So in the compact open subspace $Y$ the closure of a set can be reached by adding limits of sequences repeatedly, but one step is not always enough.
