---
name: A four-point crown with two leaves
aliases: []
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CrownWithLeaves.Point
  module: TopologyByExample.Spaces.CrownWithLeaves
forms:
  subject: the four-point crown with two leaves
---
## Definition

Start with the [four-point crown](../four-point-crown/index.md),
writing $r_0,r_1$ for its minimal points, the *roots*, and $h_0,h_1$ for its
maximal points, the *hubs*. Adjoin a *leaf* $\ell_i$ above each root $r_i$. A subset of these six points is open exactly
when, for each $i\in\{0,1\}$, including $r_i$ forces it to include
$h_0,h_1$ and $\ell_i$.

## Description

The space is [finite](finite.md) and hence
[compact](../../theorems/finite-implies-compact.md). Each root
[is a cut point](has-cut-point.md). The three pairs of points
play distinct topological roles, so the
[homeomorphism group is abelian](abelian-homeomorphism-group.md).
Flipping all three pairs at once gives a
[homeomorphism without fixed points](homeomorphism-fixed-point-property.md).
