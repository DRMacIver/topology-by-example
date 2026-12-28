---
name: 'Submaximal $T_1$ spaces are punctiform'
kind: implication
hypotheses: [submaximal, t1]
conclusion: punctiform
status: lean
lean: TopologyByExample.SubmaximalSpace.punctiform
---
## Statement

Every [submaximal](../properties/submaximal.md) [$T_1$](../properties/t1.md)
space is [punctiform](../properties/punctiform.md).

## Proof

Suppose a compact connected set $K$ contains two distinct points.
No point of $K$ can be isolated in the ambient space, since its
singleton would then be clopen and separate $K$. But in a submaximal
space a compact set contains only
[finitely many nonisolated points](submaximal-compact-nonisolated.md).
Thus $K$ is finite, hence discrete by $T_1$, a contradiction.
$\blacksquare$
