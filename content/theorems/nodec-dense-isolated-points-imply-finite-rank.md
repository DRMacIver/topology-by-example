---
name: 'A nodec space with dense isolated points has finite rank'
kind: implication
hypotheses: [nodec, dense-isolated-points]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.NodecSpace.finiteRank
---
## Statement

A [nodec](../properties/nodec.md) space with
[dense isolated points](../properties/dense-isolated-points.md) has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

The first derivative is the closed set of nonisolated points. It has
empty interior and hence is nowhere dense. So every subset of the first
derivative is closed by the nodec condition. The first derivative is
therefore discrete and the second derivative is empty. $\blacksquare$
