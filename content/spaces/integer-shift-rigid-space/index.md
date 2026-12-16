---
name: Integer-shift chain of rigid squares
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.IntegerShiftRigidSpace.Point
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle06
forms:
  subject: the integer-shift chain of rigid squares
---
## Definition

A $\mathbb{Z}$-indexed chain of copies of a compact connected rigid square with rigid dendrite attachments, obtained by identifying the upper-right corner $(1, 1)$ of copy $m$ with the lower-left corner $(0, 0)$ of copy $m + 1$ for every $m \in \mathbb{Z}$, equipped with the weak topology induced by the copies.

## Description

The space is [Hausdorff](t2.md). Shifting each copy by $+1$ is a homeomorphism of infinite order, so the homeomorphism group is [not torsion](torsion-homeomorphism-group.md). On the other hand, the gluing points are topologically characterized as the points whose removal splits the space into two disjoint open sets with non-compact closures; combined with the rigidity of each square, this forces every homeomorphism to be an integer shift, so the homeomorphism group is [countable](countable-homeomorphism-group.md).
