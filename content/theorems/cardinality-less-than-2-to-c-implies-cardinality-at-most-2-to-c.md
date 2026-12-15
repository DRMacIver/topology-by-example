---
name: 'If $|X|<2^{\mathfrak c}$, then $|X|\leq 2^{\mathfrak c}$'
kind: implication
hypotheses: [cardinality-less-than-2-to-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_4
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c1_4 _ h1)"
---
## Statement

If $|X|<2^{\mathfrak c}$, then $|X|\leq 2^{\mathfrak c}$.

## Proof

A strict cardinal bound implies the corresponding weak bound. $\blacksquare$
