---
name: 'Cantor–Bendixson rank of door spaces failing T₁'
kind: implication
hypotheses: [door, ~discrete, ~almost-discrete, ~t1]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.DoorSpace.finiteRank
---
## Statement

Every [door space](../properties/door.md) with at least two nonisolated points that fails [$T_1$](../properties/t1.md)
has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

Choose $p$ from the [principal ultrafilter description](door-principal-presentation.md).
The first derivative omits $p$, which is isolated. Each point $x$ in this
derivative has the open neighbourhood $\{x,p\}$ meeting it only at $x$.
Thus the second derivative is empty. $\blacksquare$
