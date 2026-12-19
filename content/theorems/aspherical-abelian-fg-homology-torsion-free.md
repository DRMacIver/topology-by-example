---
name: Finitely generated homology and abelian fundamental groups of aspherical spaces
kind: implication
hypotheses: [aspherical, abelian-fundamental-group, finitely-generated-homology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.AveragedCones.torsionFree_of_fg_homology
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
and [finitely generated total homology](../properties/finitely-generated-homology.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fundamental groups are
[finitely generated](abelian-fundamental-group-finitely-generated-homology-implies-finitely-generated-fundamental-group.md).
The integral homology vanishes in all sufficiently high degrees,
so in particular in some odd degree. Apply the
[odd homology criterion](aspherical-odd-homology-detects-torsion.md)
at every basepoint. $\blacksquare$
