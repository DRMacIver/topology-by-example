---
name: Sequence attached to the tree of cofinite branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeAt.nontrivial_of_left}
lean:
  type: TopologyByExample.SequenceWedge.Branches
  module: TopologyByExample.Spaces.SequenceWedgeExamples
forms:
  subject: the sequence attached to the tree of cofinite branches
---
## Definition

Let $Y$ be the [tree of cofinite branches](../cofinite-branch-tree/index.md)
and let $p$ be its empty word. Identify $p$ with the limit of a
convergent sequence whose isolated terms $D=\{d_0,d_1,\ldots\}$
are disjoint from $Y$. A subset $U$ of the resulting wedge is
open if $U\cap Y$ is open in $Y$ and $D\setminus U$ is finite
whenever $p\in U$.

## Description

The space is [countable](countable.md), [$T_1$](t1.md) and
[quasi-regular](quasi-regular.md). Yet the cozero set $D$
has [no cozero complement](cozero-complemented.md).
