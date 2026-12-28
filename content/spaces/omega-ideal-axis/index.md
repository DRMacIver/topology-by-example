---
name: The marked rational plane refined by an intersection of maximal codense ideals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IdealAxis.Many
  module: TopologyByExample.Spaces.IdealAxis
forms:
  subject: the marked rational plane refined by an intersection of maximal codense ideals
---
## Definition

Let $X$ be the [rational plane with a dense part of its horizontal
axis made open](../open-rational-axis/index.md). Choose
[pairwise disjoint dense sets](../open-rational-axis/omega-resolvable.md)
$D_0,D_1,\ldots$ in $X$.

For each $n$, [extend](../../theorems/maximal-codense-ideals.md)
the ideal of subsets of $X\setminus D_n$ to a
[maximal codense ideal](../../glossary/maximal-codense-ideal.md)
$\mathcal M_n$. Put $\mathcal I=\bigcap_n\mathcal M_n$
and give $X$ the topology with basis all $U\setminus E$ for $U$
open in the original topology and $E\in\mathcal I$.

## Description

The refinement is [countable](countable.md),
[submetrizable](submetrizable.md), [nodec](nodec.md)
and [ω-resolvable](omega-resolvable.md). It
[fails cozero complementation](cozero-complemented.md).
