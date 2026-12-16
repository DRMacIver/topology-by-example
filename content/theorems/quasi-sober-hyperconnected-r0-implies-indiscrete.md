---
name: Quasi-sober hyperconnected $R_0$ spaces are indiscrete
kind: implication
hypotheses: [quasi-sober, hyperconnected, r0]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscrete_of_quasiSober_preirreducible_r0
cross_ids:
  pi-base: [T000514]
---
## Statement

Every quasi-sober hyperconnected $R_0$ space is indiscrete.

## Proof

The empty space is indiscrete. Otherwise the whole space is
irreducible and closed, so it has a generic point. Every point lies in
the closure of this singleton and is therefore topologically
indistinguishable from the generic point by $R_0$. Thus any nonempty
open set is the whole space. $\blacksquare$
