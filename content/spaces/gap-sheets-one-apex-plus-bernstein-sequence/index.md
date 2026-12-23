---
name: "Sum of the space of two sheets over a Hausdorff gap with one apex and the Bernstein sequence space"
construction:
  operator: sum
  args: [gap-sheets-one-apex, bernstein-sequence]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "(TopologyByExample.GapSheets {true}) ⊕ TopologyByExample.BernsteinSequence"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the disjoint sum of the space of two sheets over a Hausdorff gap with one apex and the Bernstein sequence space"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md), and let $Y$ be the [Bernstein sequence space](../bernstein-sequence/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup Y$.

## Description

The spaces [$X$](../gap-sheets-one-apex/frechet-urysohn.md) and [$Y$](../bernstein-sequence/frechet-urysohn.md) are Fréchet–Urysohn, and so is [the sum](../../theorems/sum-frechet-urysohn.md). In the same way the sum is [separable](../../theorems/sum-separable.md) and [scattered](../../theorems/sum-scattered.md), since $X$ is [separable](../gap-sheets-one-apex/separable.md) and [scattered](../gap-sheets-one-apex/scattered.md), and so is $Y$, which is [separable](../bernstein-sequence/separable.md) and [scattered](../bernstein-sequence/scattered.md).

The space $X$ is [semiregular](../gap-sheets-one-apex/semiregular.md) but [not regular](../gap-sheets-one-apex/regular.md), and $Y$ is [regular](../bernstein-sequence/regular.md), hence [semiregular](../../theorems/regular-implies-semiregular.md). So the sum is [semiregular](../../theorems/sum-semiregular.md) but [not regular](../../theorems/sum-regular.md).

The space $X$ is [countably paracompact](../gap-sheets-one-apex/countably-paracompact.md). The space $Y$ is regular and [Lindelöf](../bernstein-sequence/lindelof.md), hence [paracompact](../../theorems/regular-lindelof-implies-paracompact.md). So the sum is [countably paracompact](../../theorems/sum-countably-paracompact.md). Its cardinality is $\mathfrak c$, since $X$ has cardinality $\aleph_1\le\mathfrak c$ and $Y$ has [cardinality $\mathfrak c$](../bernstein-sequence/cardinality-c.md).
