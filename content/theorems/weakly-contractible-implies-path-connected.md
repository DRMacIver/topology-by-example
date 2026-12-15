---
name: 'Weakly contractible spaces are path connected'
kind: implication
hypotheses: [weakly-contractible]
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a12_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a12_1 _ _ h1)"
---
## Statement

Weakly contractible spaces are path connected.

## Proof

Given $x,y\in X$, map the two points of $S^0$ to $x$ and $y$. A homotopy to a constant map supplies
paths from both points to a common endpoint. Following the first path and then the reverse of the
second joins $x$ to $y$. $\blacksquare$
