---
name: The marked rational plane refined by one maximal codense ideal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IdealAxis.Single
  module: TopologyByExample.Spaces.IdealAxis
forms:
  subject: the marked rational plane refined by one maximal codense ideal
---
## Definition

Let $X$ be the [rational plane with a dense part of its horizontal
axis made open](../open-rational-axis/index.md). Choose
[pairwise disjoint dense sets](../open-rational-axis/omega-resolvable.md)
$D_0,D_1,\ldots$ in $X$.

[Extend](../../theorems/maximal-codense-ideals.md) the ideal of subsets
of $X\setminus D_0$ to a [maximal codense ideal](../../glossary/maximal-codense-ideal.md)
$\mathcal M$. Give $X$ the topology with basis all $U\setminus E$ for
$U$ open in $X$ and $E\in\mathcal M$.

## Description

This [countable](countable.md) [submetrizable](submetrizable.md) space
is [submaximal](submaximal.md) and
[fails cozero complementation](cozero-complemented.md).
