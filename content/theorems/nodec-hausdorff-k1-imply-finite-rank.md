---
name: 'Hausdorff nodec $k_1$-spaces have finite rank'
kind: implication
hypotheses: [t2, k1-space, nodec]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.NodecSpace.finiteRank_of_k1
---
## Statement

A [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md)
[$k_1$-space](../properties/k1-space.md) has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

Let $D$ be any subset of the first derivative. Its intersection with
each compact set is [finite](nodec-hausdorff-compact-nonisolated.md),
hence closed. The $k_1$ property now implies that $D$ is closed.
Thus the first derivative is discrete and the second is empty. $\blacksquare$
