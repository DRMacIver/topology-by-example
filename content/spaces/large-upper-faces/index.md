---
name: Upper topology on finite faces of a large set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeFaces.Space false
  module: TopologyByExample.Spaces.LargeFaces
forms:
  subject: the upper topology on finite faces of a large set
---
## Definition

Let $A=\mathcal P(\mathbb R)$. The points are the nonempty finite subsets
of $A$, called faces. As in the [upper topology on finite faces of the reals](../real-upper-faces/index.md),
take as open sets the families closed under passage to larger faces.
The least open neighbourhood of $F$ is the cone
$$
C(F)=\{G:F\subseteq G\}.
$$
For $a\in A$ write $S_a=C(\{a\})$.

## Description

The cones form a [point-finite base](point-finite-base.md).
Although the space is [hyperconnected](hyperconnected.md), its
[density exceeds the continuum](density-at-most-c.md) and the cover
by the sets $S_a$ witnesses [failure of strong star-Lindelöfness](strongly-star-lindelof.md).
