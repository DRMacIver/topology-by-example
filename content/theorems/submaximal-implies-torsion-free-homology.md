---
name: "Submaximal spaces have torsion-free homology"
kind: implication
hypotheses: [submaximal]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.SubmaximalSpace.torsionFree_homology
---
## Statement

Every [submaximal](../properties/submaximal.md) space has
[torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The [homology theorem](submaximal-homology.md) rules out torsion
in every degree by carrying any proposed torsion relation into
a finite subspace. $\blacksquare$
