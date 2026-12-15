---
name: 'If $|X|\leq 2^{\mathfrak c}$ and $|X|\not< 2^{\mathfrak c}$, then $|X|=2^{\mathfrak c}$'
kind: implication
hypotheses: [cardinality-at-most-2-to-c, ~cardinality-less-than-2-to-c]
conclusion: cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c1_1 _ h1 h2)"
---
## Statement

If $|X|\leq 2^{\mathfrak c}$ and $|X|\not< 2^{\mathfrak c}$, then $|X|=2^{\mathfrak c}$.

## Proof

The second hypothesis gives $2^{\mathfrak c}\leq |X|$ by comparability of cardinals. Apply
antisymmetry. $\blacksquare$
