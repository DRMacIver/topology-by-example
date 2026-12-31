---
name: 'Torsion and countably compact point closures in finite-dimensional meta-Lindelöf spaces'
kind: general
concerns:
  properties: [meta-lindelof, finite-dimensional, aspherical, countably-compact, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.Escape.of_points
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md) with
[countably compact](../properties/countably-compact.md) singleton
closures. Suppose each point has an open neighbourhood such that
any two paths in it with the same endpoints are homotopic in $X$
relative to their endpoints. Then the
[fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Let $d$ bound the covering dimension and set $b=(d+1)(d+2)$.
The [periodic chain argument](finite-dimension-compact-images-torsion.md)
uses the covering hypotheses only to refine the path neighbourhoods
over the supports of finitely many singular chains through degree $b$.
The supports project to an image of the finite disjoint union of the
corresponding standard simplices. This domain is compact and second
countable, so [countable compactness of point closures suffices](finite-dimension-countably-compact-point-closures.md)
for the same multiplicity bound $b$. The comparison then excludes
every nontrivial finite cyclic subgroup. $\blacksquare$
