---
name: Hyperconnected $R_1$ spaces are indiscrete
kind: implication
hypotheses: [r1, hyperconnected]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscrete_of_r1_preirreducible
cross_ids:
  pi-base: [T000262]
---
## Statement

Every hyperconnected $R_1$ space is indiscrete.

## Proof

Two topologically distinguishable points would have disjoint open
neighbourhoods by $R_1$, contrary to hyperconnectedness. Thus every
nonempty open set contains every point. $\blacksquare$
