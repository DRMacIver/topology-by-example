---
name: 'If $|X|=2^{\mathfrak c}$, then $|X|\leq 2^{\mathfrak c}$'
kind: implication
hypotheses: [cardinality-2-to-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c1_2 _ h1)"
---
## Statement

If $|X|=2^{\mathfrak c}$, then $|X|\leq 2^{\mathfrak c}$.

## Proof

Substitute $2^{\mathfrak c}$ for $|X|$ and apply reflexivity. $\blacksquare$
