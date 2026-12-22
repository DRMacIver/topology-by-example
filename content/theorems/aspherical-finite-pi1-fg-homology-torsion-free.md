---
name: Aspherical spaces with finite fundamental groups and finitely generated homology have torsion-free fundamental groups
kind: implication
hypotheses: [aspherical, finite-fundamental-group, finitely-generated-homology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.AveragedCones.torsionFree_of_finite_fg
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[finite fundamental groups](../properties/finite-fundamental-group.md)
and [finitely generated homology](../properties/finitely-generated-homology.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Finite generation of the total integral homology implies that the
homology vanishes in all sufficiently high degrees. A nontrivial
fundamental group at any point would give
[nonzero homology in arbitrarily high degrees](aspherical-finite-group-unbounded-homology.md).
Thus every fundamental group is trivial. $\blacksquare$
