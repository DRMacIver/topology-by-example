---
name: Aspherical spaces with finite fundamental groups and torsion-free homology have torsion-free fundamental groups
kind: implication
hypotheses: [aspherical, finite-fundamental-group, torsion-free-homology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.AveragedCones.torsionFree_of_finite_homology
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[finite fundamental groups](../properties/finite-fundamental-group.md)
and [torsion-free integral homology](../properties/torsion-free-homology.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [rational homology vanishes in positive degrees](aspherical-finite-pi1-positive-rational-homology.md).
Hence each integral cycle of positive degree bounds a rational chain.
Clearing the denominators makes a positive multiple of the cycle an
integral boundary. By torsion-freeness the cycle itself bounds, so
all positive integral homology vanishes. A nontrivial fundamental
group at any point would give
[nonzero homology in arbitrarily high degrees](aspherical-finite-group-unbounded-homology.md).
Thus every fundamental group is trivial. $\blacksquare$
