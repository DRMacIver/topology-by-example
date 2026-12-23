---
name: Alexandroff duplicate of the ladder tree
construction:
  operator: alexandroff-duplicate
  args: [ladder-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.LadderTree.Space
  module: TopologyByExample.Operators.DuplicateSelections
forms:
  subject: the Alexandroff duplicate of the ladder tree
---
## Definition

Let $X$ be the [ladder tree](../ladder-tree/index.md). Its
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) has underlying set $X\times\{0,1\}$. Each point $(x,1)$
is isolated. A basic neighbourhood of $(x,0)$ has the form
$$
(U\times\{0,1\})\setminus\{(x,1)\},
$$
where $U$ is an open neighbourhood of $x$ in $X$.

## Description

The ladder tree is [ω-Rothberger](../ladder-tree/omega-rothberger.md) and has
[groupable ω-subcovers](../ladder-tree/omega-choose-groupable.md), and
[both properties pass to the duplicate](../../theorems/alexandroff-duplicate-selection-lift.md). The second player has
[no winning strategy](../ladder-tree/strategically-menger.md) in the Menger game on $X$, and
[a strategy for the duplicate would give one for $X$](../../theorems/alexandroff-duplicate-selection-reflection.md). The
duplicate is [not $k$-Lindelöf](../../theorems/alexandroff-duplicate-compact-cover-games.md), as $X$ is
[not $k$-Lindelöf](../ladder-tree/k-lindelof.md).

The ladder tree is [not Baire](../ladder-tree/baire.md), but its duplicate is
[Baire](../../theorems/alexandroff-duplicate-baire.md).
