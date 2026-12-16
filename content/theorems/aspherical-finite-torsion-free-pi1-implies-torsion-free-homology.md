---
name: Aspherical spaces with finite torsion-free fundamental groups have torsion-free homology
kind: implication
hypotheses: [aspherical, finite-fundamental-group, torsion-free-fundamental-group]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.ComponentHomology.torsionFree
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[finite](../properties/finite-fundamental-group.md)
[torsion-free](../properties/torsion-free-fundamental-group.md)
fundamental groups has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

A finite torsion-free group is trivial. Together with asphericity this
gives vanishing of all positive homotopy groups and hence of
[all positive homology groups](trivial-positive-homotopy-implies-trivial-positive-homology.md).
The remaining group $H_0(X;\mathbb Z)$ is free abelian on the path
components, so is torsion-free as well. $\blacksquare$
