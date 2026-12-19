---
property: finitely-generated-homology
value: false
when: [homology-torsion]
status: lean
lean: TopologyByExample.AttachedRay.not_fg_homology
lean_proof: "TopologyByExample.AttachedRay.not_fg_homology (TopologyByExample.AttachedRay.vertex A) h_homology_torsion"
---
Choose a nonzero torsion class in $H_d(B;\mathbb Z)$.
Here $d>0$ since $H_0(B;\mathbb Z)=\mathbb Z$.
The [retraction](../index.md) onto copy $n$ recovers that class
from its image in copy $n$ and kills its images in all other copies,
since a constant map factors through a point.
If finitely many cycles generated $H_d(R(B);\mathbb Z)$, their
finitely many simplices would have bounded height. Retraction
onto a higher copy would kill all the generators, a contradiction. $\blacksquare$
