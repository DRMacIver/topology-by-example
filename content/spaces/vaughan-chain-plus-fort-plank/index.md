---
name: "Sum of the Jones chain of Vaughan's space and the Fort plank"
construction:
  operator: sum
  args: [vaughan-chain, fort-plank]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.VaughanChain ⊕ (OnePoint ℕ × OnePoint (WithDiscreteTopology ℝ))"
  module: TopologyByExample.Spaces.FortPlank
forms:
  subject: "the disjoint sum of the Jones chain of Vaughan's space and the Fort plank"
---
## Definition

Let $X$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md), and let $Y=K\times F$ be the [Fort plank](../fort-plank/index.md), the product of the [convergent sequence with its limit](../opc-discrete-naturals/index.md) $K$ and the [uncountable Fort space](../fort-uncountable/index.md) $F$. The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The sum is [regular](../../theorems/sum-regular.md), [scattered](../../theorems/sum-scattered.md), [sequentially compact](../../theorems/sum-sequentially-compact.md) and [Fréchet–Urysohn](../../theorems/sum-frechet-urysohn.md), but it is [not functionally Hausdorff](../../theorems/sum-functionally-hausdorff.md) and [not first countable](../../theorems/sum-first-countable.md). The two failures come from different summands.

The chain $X$ is [regular](../vaughan-chain/regular.md), [scattered](../vaughan-chain/scattered.md), [sequentially compact](../vaughan-chain/sequentially-compact.md) and [first countable](../vaughan-chain/first-countable.md), hence [Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md). It is [not functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md), because every continuous real function takes the same value at its two ends.

The space $F$ is [Eberlein compact](../fort-uncountable/eberlein-compact.md), and so is $K$, since [compact metrizable spaces are Eberlein compact](../../theorems/compact-metrizable-implies-eberlein-compact.md). Hence $Y$ is [Eberlein compact](../../theorems/product-eberlein-compact.md), and therefore Hausdorff, regular, [Corson compact](../../theorems/eberlein-compact-implies-corson-compact.md) and [Fréchet–Urysohn](../../theorems/corson-compact-implies-frechet-urysohn.md). The spaces $K$ and $F$ are [scattered](../../theorems/almost-discrete-implies-scattered.md), since each has exactly one point that is not isolated, so $Y$ is [scattered](../../theorems/product-scattered.md) and [sequentially compact](../../theorems/compact-scattered-implies-sequentially-compact.md). But $F$ is [not first countable](../../families/fort-spaces/values/not-first-countable.md), and so [neither is $Y$](../../theorems/product-first-countable-second-factor.md).
