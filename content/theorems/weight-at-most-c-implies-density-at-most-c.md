---
name: 'Weight at most $\mathfrak c$ implies density at most $\mathfrak c$'
kind: implication
hypotheses: [weight-at-most-c]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c2_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c2_1 _ _ inferInstance)"
---
## Statement

Weight at most $\mathfrak c$ implies density at most $\mathfrak c$.

## Proof

Choose one point in each nonempty member of a base of size at most $\mathfrak c$. The chosen set has
size at most $\mathfrak c$ and meets every nonempty open set. $\blacksquare$
