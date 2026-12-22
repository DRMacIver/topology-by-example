---
name: Aspherical Artinian spaces have torsion-free fundamental groups
kind: implication
hypotheses: [artinian, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.torsionFree
---
## Statement

Every [aspherical](../properties/aspherical.md)
[Artinian space](../properties/artinian.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Take a [finite open cover by nonempty ultraconnected subspaces](artinian-ultraconnected-cover.md).
Each is Alexandrov as a subspace of an
[Alexandrov space](artinian-implies-alexandrov.md), hence
[weakly contractible](alexandrov-ultraconnected-nonempty-implies-weakly-contractible.md)
and therefore [simply connected](weakly-contractible-implies-simply-connected.md).
Apply the [finite cover theorem](aspherical-simple-finite-cover-torsion-free.md).
$\blacksquare$
