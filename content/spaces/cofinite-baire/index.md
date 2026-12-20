---
name: Cofinite extension of Baire space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteBaire.Space
  module: TopologyByExample.Spaces.CofiniteBaire
forms:
  subject: the cofinite extension of Baire space
---
## Definition

To [Baire space](../baire-space/index.md) $B=\mathbb N^{\mathbb N}$
adjoin a disjoint copy $D$ of $\mathbb N$. Declare the empty set open.
A nonempty set is open precisely when its trace on $B$ is open in $B$
and it contains all but finitely many points of $D$.

## Description

The added points force any two nonempty open sets to
[intersect](hyperconnected.md). The space is
[metacompact](metacompact.md) and [second countable](second-countable.md).
Yet the coordinates on $B$ yield a sequence of $\omega$-covers that
[defeats every finite selection](omega-menger.md).
