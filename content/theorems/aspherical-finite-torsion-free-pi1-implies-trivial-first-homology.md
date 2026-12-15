---
name: First homology of aspherical spaces with finite torsion-free fundamental groups
kind: implication
hypotheses: [aspherical, finite-fundamental-group, torsion-free-fundamental-group]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.ComponentHomology.trivialFirst
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[finite](../properties/finite-fundamental-group.md)
[torsion-free](../properties/torsion-free-fundamental-group.md)
fundamental groups has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

In a finite group every element has finite order, so torsion-freeness
makes every fundamental group trivial. Asphericity handles the higher
homotopy groups. Thus
[all positive homology vanishes](trivial-positive-homotopy-implies-trivial-positive-homology.md),
in particular $H_1(X;\mathbb Z)$. $\blacksquare$
