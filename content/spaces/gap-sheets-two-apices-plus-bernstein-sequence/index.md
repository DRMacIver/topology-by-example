---
name: "Sum of the space of two sheets over a Hausdorff gap with two apices and the Bernstein sequence space"
construction:
  operator: sum
  args: [gap-sheets-two-apices, bernstein-sequence]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "(TopologyByExample.GapSheets Set.univ) ⊕ TopologyByExample.BernsteinSequence"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the disjoint sum of the space of two sheets over a Hausdorff gap with two apices and the Bernstein sequence space"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md), and let $Y$ be the [Bernstein sequence space](../bernstein-sequence/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The spaces [$X$](../gap-sheets-two-apices/frechet-urysohn.md) and [$Y$](../bernstein-sequence/frechet-urysohn.md) are Fréchet–Urysohn, and so is [the sum](../../theorems/sum-frechet-urysohn.md). In the same way the sum is [separable](../../theorems/sum-separable.md) and [scattered](../../theorems/sum-scattered.md), since $X$ is [separable](../gap-sheets-two-apices/separable.md) and [scattered](../gap-sheets-two-apices/scattered.md), and so is $Y$, which is [separable](../bernstein-sequence/separable.md) and [scattered](../bernstein-sequence/scattered.md).

The space $X$ is [semiregular](../gap-sheets-two-apices/semiregular.md) but [not Urysohn](../gap-sheets-two-apices/urysohn.md), and $Y$ is [regular](../bernstein-sequence/regular.md), hence [semiregular](../../theorems/regular-implies-semiregular.md). So the sum is [semiregular](../../theorems/sum-semiregular.md) but [not Urysohn](../../theorems/sum-urysohn.md).

The space $X$ is [countably paracompact](../gap-sheets-two-apices/countably-paracompact.md). The space $Y$ is regular and [Lindelöf](../bernstein-sequence/lindelof.md), hence [paracompact](../../theorems/regular-lindelof-implies-paracompact.md). So the sum is [countably paracompact](../../theorems/sum-countably-paracompact.md).
