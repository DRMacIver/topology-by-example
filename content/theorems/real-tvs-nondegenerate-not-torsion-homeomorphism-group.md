---
name: "Translations of infinite order in real vector spaces"
kind: implication
hypotheses: [real-tvs-topology, nondegenerate]
conclusion: ~torsion-homeomorphism-group
status: lean
lean: TopologyByExample.VectorRecognition.not_torsion
---
## Statement

The homeomorphism group of a [nondegenerate](../properties/nondegenerate.md)
[real topological vector space](../properties/real-tvs-topology.md)
is [not torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Choose a nonzero vector $v$. Translation by $v$ is a homeomorphism.
For each positive integer $n$, its $n$th iterate takes $0$ to $nv\ne 0$. $\blacksquare$
