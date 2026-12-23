---
name: Sum of the coherent sheet and the Cantor set
construction:
  operator: sum
  args: [coherent-sheet, cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CoherentSheet ⊕ (ℕ → Bool)"
  module: TopologyByExample.Spaces.CoherentSheetGraphs
forms:
  subject: the disjoint sum of the coherent sheet and the Cantor set
---
## Definition

Let $X$ be the [coherent sheet](../coherent-sheet/index.md), and let $C$ be the [Cantor set](../cantor-set/index.md). The space is the [disjoint sum](../../operators/sum.md) $X\sqcup C$.

## Description

The space $X$ is [countably compact](../coherent-sheet/countably-compact.md), and $C$ is a compact metrizable space. So the sum is [countably compact](../../theorems/sum-countably-compact.md). It is [Fréchet–Urysohn](../../theorems/sum-frechet-urysohn.md), since $X$ is [Fréchet–Urysohn](../coherent-sheet/frechet-urysohn.md) and $C$ is metrizable. It is [totally separated](../../theorems/sum-totally-separated.md), since $X$ is [totally separated](../coherent-sheet/totally-separated.md) and $C$ is zero-dimensional and Hausdorff.

The sum is [not semiregular](../../theorems/sum-semiregular.md), since $X$ is [not semiregular](../coherent-sheet/semiregular.md), and it is [not first countable](../../theorems/sum-first-countable.md), since $X$ is [not first countable](../coherent-sheet/first-countable.md). It does [not satisfy the countable chain condition](../../theorems/sum-countable-chain-condition.md), since [$X$ does not satisfy it](../coherent-sheet/countable-chain-condition.md). The Cantor set has no isolated points, and so the sum is [not scattered](../../theorems/sum-scattered.md). It has cardinality $\mathfrak c$, since $X$ has [cardinality $\aleph_1$](../coherent-sheet/cardinality-aleph-one.md) and $C$ has [cardinality $\mathfrak c$](../cantor-set/cardinality-c.md).
