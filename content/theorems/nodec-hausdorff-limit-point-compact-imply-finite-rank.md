---
name: 'Limit point compact Hausdorff nodec spaces have finite rank'
kind: implication
hypotheses: [t2, nodec, limit-point-compact]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.NodecSpace.finiteRank_of_limitPointCompact
---
## Statement

A [limit point compact](../properties/limit-point-compact.md)
[Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

If the first derivative were infinite, it would contain an infinite
discrete subset, as in the [compact set argument](nodec-hausdorff-compact-nonisolated.md).
This subset is [closed](nodec-td-discrete-closed.md), so it has no limit
point, a contradiction. Hence the first derivative is finite, therefore
discrete by the Hausdorff property. The second derivative is empty. $\blacksquare$
