---
name: Weight at most continuum bounds the density
kind: implication
hypotheses: [weight-at-most-c]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.Cardinals.density_le_continuum_of_smallWeight
---
## Statement

If $w(X)\leq\mathfrak c$, then $d(X)\leq\mathfrak c$.

## Proof

Choose one point from each nonempty member of a basis of size at most $\mathfrak c$. The chosen points meet every nonempty open set. $\blacksquare$
