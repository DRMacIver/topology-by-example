---
name: Finite generation of homology for aspherical spaces of Euler characteristic zero with finitely generated free abelian fundamental groups
kind: implication
hypotheses: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, euler-characteristic-zero]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.AveragedCones.fg_of_euler
---
## Statement

Let $X$ be an [aspherical](../properties/aspherical.md) space of
[Euler characteristic zero](../properties/euler-characteristic-zero.md).
If its fundamental groups are
[finitely generated](../properties/finitely-generated-fundamental-group.md),
[torsion-free](../properties/torsion-free-fundamental-group.md) and
[abelian](../properties/abelian-fundamental-group.md), then $X$ has
[finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The Euler characteristic hypothesis gives
[finitely many path components](euler-characteristic-zero-finitely-many-path-components.md).
Passing to a path component preserves all homotopy groups at its
basepoints, since based spheres of positive dimension and their
homotopies remain inside the component. Thus each component has
[finitely generated total homology](aspherical-abelian-free-fg-homology.md)
and the same holds for [their union](finite-path-components-generated-homology.md).
$\blacksquare$
