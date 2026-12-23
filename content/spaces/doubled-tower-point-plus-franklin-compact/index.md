---
name: "Sum of the space of two compact Franklin–Rajagopalan spaces glued along the indices and Franklin's compactum"
construction:
  operator: sum
  args: [doubled-tower-point, franklin-compact]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DoubledTowerPoint ⊕ TopologyByExample.FranklinCompact.Space"
  module: TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
forms:
  subject: "the disjoint sum of the space of two compact Franklin–Rajagopalan spaces glued along the indices and Franklin's compactum"
---
## Definition

Let $X$ be the [space of two compact Franklin–Rajagopalan spaces glued along the indices](../doubled-tower-point/index.md), and let $Y$ be [Franklin's compactum](../franklin-compact/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The sum is [sequentially compact](../../theorems/sum-sequentially-compact.md), [separable](../../theorems/sum-separable.md), [scattered](../../theorems/sum-scattered.md) and [Hausdorff](../../theorems/sum-t2.md), but it is [not Urysohn](../../theorems/sum-urysohn.md) and [not Fréchet–Urysohn](../../theorems/sum-frechet-urysohn.md). The sum is not Urysohn because $X$ is not, and it is not Fréchet–Urysohn because $Y$ is not.

The space $X$ is [Hausdorff](../doubled-tower-point/t2.md) but [not Urysohn](../doubled-tower-point/urysohn.md): the two points $(\infty,0)$ and $(\infty,1)$ do not have disjoint closed neighbourhoods. It is [sequentially compact](../doubled-tower-point/sequentially-compact.md), [separable](../doubled-tower-point/separable.md) and [scattered](../doubled-tower-point/scattered.md).

The space $Y$ is [compact](../franklin-compact/compact.md), [Hausdorff](../franklin-compact/t2.md), [separable](../franklin-compact/separable.md) and [scattered](../franklin-compact/scattered.md), and [compact scattered spaces are sequentially compact](../../theorems/compact-scattered-implies-sequentially-compact.md). It is [sequential](../franklin-compact/sequential.md) but [not Fréchet–Urysohn](../franklin-compact/frechet-urysohn.md): some point in the closure of a set is not the limit of any sequence in that set.
