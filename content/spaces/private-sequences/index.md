---
name: Cocountable fan with private sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateSequences.Space
  module: TopologyByExample.Spaces.PrivateSequences
forms:
  subject: the cocountable fan with private sequences
---
## Definition

Start with a discrete copy $D$ of the real numbers. For $i\in\mathbb N$
adjoin a tip $p_i$ and a sequence of isolated points
$(x_{i,n})_{n\in\mathbb N}$. All these points are distinct.

A set $U$ is open if and only if, for each $p_i\in U$, the set
$D\setminus U$ is countable and $x_{i,n}\in U$ for all but
finitely many $n$.

## Description

The space is [$T_1$](t1.md). The separate sequences give a
[regular open base](semiregular.md), while the common set $D$
forces any countable family of neighbourhoods of tips to have
nonempty intersection. Consequently the space
[fails metacompactness](metacompact.md), although it is
[Lindelöf](lindelof.md).
