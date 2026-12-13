---
name: Hausdorff torsion non-compact-open space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point
  module: TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
forms:
  subject: the Hausdorff torsion non-compact-open space
---
## Definition

A space consisting of an apex together with, for each $j \in \mathbb{N}$, three clopen copies of the $j$-th compact connected rigid dendrite subtree $R_j$. A basic open neighbourhood of the apex contains the $0$-th copies of $R_j$ for all $j \ge n$ and the $1$-st copies for all $j$ whose first pairing coordinate is at least $n$, while the $2$-nd copies never accumulate at the apex.

## Description

Every homeomorphism fixes the apex (the unique singleton connected component) and permutes each triple of copies of $R_j$ identically on each rigid subtree, so the space is [Hausdorff](t2.md), [not compact](compact.md), [disconnected](connected.md), and has the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md). Its homeomorphism group is [torsion](torsion-homeomorphism-group.md) of exponent $6$, [non-abelian](abelian-homeomorphism-group.md), and [uncountable](countable-homeomorphism-group.md), while composition fails to be continuous in the [compact-open topology](compact-open-homeo-group.md).
