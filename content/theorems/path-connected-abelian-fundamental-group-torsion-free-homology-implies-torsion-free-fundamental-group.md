---
name: Torsion-free homology detects torsion-free abelian fundamental groups
kind: implication
hypotheses: [path-connected, abelian-fundamental-group, torsion-free-homology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LocalOrderCover.torsionFree_of_abelian
---
## Statement

Every [path-connected](../properties/path-connected.md) space with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
and [torsion-free integral homology](../properties/torsion-free-homology.md)
has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

At any basepoint the degree-one Hurewicz isomorphism identifies the
abelianisation of the fundamental group with the first integral
homology group. The fundamental group is already abelian, so it is
isomorphic to a torsion-free group. $\blacksquare$
