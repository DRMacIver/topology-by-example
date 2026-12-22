---
value: true
status: lean
lean: TopologyByExample.Zigzag.circle_torsionFree
---
Send $v_i(z)$ and $e_i(z)$ to $z$ at level $i$ in the
[circle tower](../circle-tower/index.md). This is continuous by
the incidence rule. Every homology class of the tower
[comes from a single circle](../circle-tower/torsion-free-homology.md),
so the induced map is onto.

A singular cycle lies in a finite stretch by compactness. The
[folds](aspherical.md) carry it to a vertex circle, and further
folds act by squaring. If its image bounds in the tower, a bounding
chain lies below some later level. Retract that part of the tower
to the later circle by iterated squaring. This gives a bounding
chain for the further folded cycle, proving injectivity.
Thus the zigzag inherits torsion-free homology from the tower. $\blacksquare$
