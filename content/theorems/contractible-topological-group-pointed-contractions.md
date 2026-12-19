---
name: Contractible topological groups admit pointed contractions
kind: implication
hypotheses: [admits-topological-group-structure, contractible]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.AdmitsTopologicalGroupStructure.homotopicRel_const
---
## Statement

A [contractible](../properties/contractible.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
admits [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Choose a compatible group operation and let $F_t$ be any contraction.
For a prescribed point $b$, put
$$
G_t(x)=F_t(x)F_t(b)^{-1}b.
$$
The group operations are continuous, so $G$ is a homotopy. It fixes
$b$ throughout, starts at the identity and ends at the constant map
with value $b$. $\blacksquare$
