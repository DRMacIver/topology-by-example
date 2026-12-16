---
name: Every $R_1$ space is quasi-sober
kind: implication
hypotheses: [r1]
conclusion: quasi-sober
status: lean
lean: instance
cross_ids:
  pi-base: [T000519]
---
## Statement

Every $R_1$ space is quasi-sober.

## Proof

Let $F$ be an irreducible closed set and choose $x\in F$.
If any point of $F$ were topologically distinguishable from $x$,
the two points would have disjoint open neighbourhoods, contradicting
irreducibility. Thus every point of $F$ belongs to the closure of
$\{x\}$, and this closure equals $F$ since $F$ is closed. $\blacksquare$
