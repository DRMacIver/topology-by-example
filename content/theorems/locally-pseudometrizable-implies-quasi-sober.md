---
name: 'Quasi-sobriety from local pseudometrizability'
kind: implication
hypotheses: [locally-pseudometrizable]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.quasiSober_of_local_pseudo
cross_ids:
  pi-base: [T000521]
---
## Statement

Every locally pseudometrizable space is quasi-sober.

## Proof

Let $F$ be a nonempty irreducible closed set and take an open
pseudometrizable subspace $U$ meeting it. The trace $F\cap U$ is
irreducible, so its points are at pairwise distance zero. Since the
trace is closed in $U$, it is the closure there of any one of its
points. It is also dense in $F$ by irreducibility. Thus any point
of the trace is generic for $F$.
$\blacksquare$
