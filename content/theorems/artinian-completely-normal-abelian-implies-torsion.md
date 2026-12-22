---
name: Abelian homeomorphism groups of completely normal Artinian spaces are torsion
kind: implication
hypotheses: [artinian, completely-normal, abelian-homeomorphism-group]
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.ArtinianSpace.torsion
---
## Statement

If a [completely normal](../properties/completely-normal.md)
[Artinian space](../properties/artinian.md) has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then this group is [torsion](../properties/torsion-homeomorphism-group.md).

## Proof

The group induces
[only finitely many permutations of the indistinguishability classes](artinian-completely-normal-finite-action.md).
For an abelian homeomorphism group
[this forces torsion](abelian-finite-action-implies-torsion.md).
$\blacksquare$
