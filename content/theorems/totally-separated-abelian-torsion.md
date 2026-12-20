---
name: An abelian homeomorphism group on a totally separated space is torsion
kind: implication
hypotheses: [totally-separated, abelian-homeomorphism-group]
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.IndependentProjection.torsion_of_totallySeparated_abelian
---
## Statement

If a [totally separated](../properties/totally-separated.md) space has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then that group is [torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Every orbit has [at most two points](totally-separated-abelian-orbit-pairs.md).
Each homeomorphism acts on each orbit by a permutation whose square is
the identity, so its square is the identity everywhere. $\blacksquare$
