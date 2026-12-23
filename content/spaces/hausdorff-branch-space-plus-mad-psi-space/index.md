---
name: "Sum of the Hausdorff branch space over ω₁ and the MAD Ψ-space"
construction:
  operator: sum
  args: [hausdorff-branch-space, mad-psi-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.HausdorffBranchSpace ⊕ TopologyByExample.MADPsiSpace"
  module: TopologyByExample.Spaces.MADPsiSpace
forms:
  subject: "the disjoint sum of the Hausdorff branch space over ω₁ and the MAD Ψ-space"
---
## Definition

Let $X$ be the [Hausdorff branch space over ω₁](../hausdorff-branch-space/index.md), and let $Y$ be the [MAD Ψ-space](../mad-psi-space/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The sum is [separable](../../theorems/sum-separable.md), [scattered](../../theorems/sum-scattered.md), [totally separated](../../theorems/sum-totally-separated.md) and [countably metacompact](../../theorems/sum-countably-metacompact.md), but [not countably paracompact](../../theorems/sum-countably-paracompact.md), [not regular](../../theorems/sum-regular.md) and [not hereditarily separable](../../theorems/sum-hereditarily-separable.md).

The space $X$ is [separable](../hausdorff-branch-space/separable.md), [scattered](../hausdorff-branch-space/scattered.md) and [totally separated](../hausdorff-branch-space/totally-separated.md). It is [a $G_\delta$ space](../hausdorff-branch-space/gdelta-space.md), and [$G_\delta$ spaces are countably metacompact](../../theorems/gdelta-space-implies-countably-metacompact.md). It is [not regular](../hausdorff-branch-space/regular.md), [not metacompact](../hausdorff-branch-space/metacompact.md) and [not Fréchet–Urysohn](../hausdorff-branch-space/frechet-urysohn.md), so the sum is also [not metacompact](../../theorems/sum-metacompact.md) and [not Fréchet–Urysohn](../../theorems/sum-frechet-urysohn.md).

The space $Y$ is [separable](../mad-psi-space/separable.md), [scattered](../mad-psi-space/scattered.md) and [countably metacompact](../mad-psi-space/countably-metacompact.md). It is [zero-dimensional](../mad-psi-space/zero-dimensional.md) and [Hausdorff](../mad-psi-space/t2.md), hence [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md). The points of $Y$ outside $\mathbb N$ form a closed discrete subset of cardinality $\mathfrak c$. Since [a separable space with a closed discrete subspace of cardinality $\mathfrak c$ is not countably paracompact](../../theorems/jones-lemma-countably-paracompact.md), $Y$ is [not countably paracompact](../mad-psi-space/countably-paracompact.md). An uncountable discrete subspace is not separable, so $Y$ is not hereditarily separable, although [$X$ is](../hausdorff-branch-space/hereditarily-separable.md).
