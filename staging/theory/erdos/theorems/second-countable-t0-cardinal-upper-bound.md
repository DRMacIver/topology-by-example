---
name: A cardinal upper bound from a countable base
kind: general
status: lean
lean: TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
concerns:
  spaces: [complete-erdos-space]
  properties: [second-countable, t0]
---
## Statement

Every second-countable $T_0$ space has cardinality at most $\mathfrak c$.

## Proof

Choose a countable base $\mathcal B$. Associate to each point the set of members of $\mathcal B$ containing it. The $T_0$ condition makes these sets different for different points. This injects the space into $\mathcal P(\mathcal B)$, whose cardinality is at most $2^{\aleph_0}=\mathfrak c$. $\blacksquare$
