---
name: 'A density bound on ordinal spaces'
kind: implication
hypotheses: [ordinal-space, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrdinalTopologySpace.cardinality_of_density
---
## Statement

If an ordinal space has density at most $\mathfrak c$, then it has
cardinality at most $\mathfrak c$.

## Proof

Let $D$ be dense with $|D|\leq\mathfrak c$. The successor of every point
other than a possible last point is isolated, so it belongs to $D$.
Distinct points have distinct successors. Allowing one extra value for a
last point gives $|X|\leq |D|+1\leq\mathfrak c$. $\blacksquare$
