---
name: Alexandroff duplicate of the ladder tree with countable exceptional sets
construction:
  operator: alexandroff-duplicate
  args: [countable-ladder-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableLadderTree.Space
  module: TopologyByExample.Operators.DuplicateSelections
forms:
  subject: the Alexandroff duplicate of the ladder tree with countable exceptional sets
---
## Definition

Let $X$ be the [ladder tree with countable exceptional sets](../countable-ladder-tree/index.md). Its
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) has underlying set $X\times\{0,1\}$. Each point $(x,1)$
is isolated. A basic neighbourhood of $(x,0)$ has the form
$$
(U\times\{0,1\})\setminus\{(x,1)\},
$$
where $U$ is an open neighbourhood of $x$ in $X$.

## Description

The space is [Hausdorff](../../theorems/alexandroff-duplicate-t2.md) and
[Lindelöf](../../theorems/alexandroff-duplicate-lindelof.md), and it is a
[P-space](../../theorems/alexandroff-duplicate-p-space.md), because $X$ has these properties. It is therefore
[ω-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md). Unlike $X$, which is
[not Baire](../countable-ladder-tree/baire.md), it is [Baire](../../theorems/alexandroff-duplicate-baire.md).

The second player has no winning strategy in the Menger game on $X$, and
[a strategy for the duplicate would give one for $X$](../../theorems/alexandroff-duplicate-selection-reflection.md).
