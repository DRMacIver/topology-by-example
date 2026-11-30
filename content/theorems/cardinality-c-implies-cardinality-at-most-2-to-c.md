---
name: Every space of cardinality $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- cardinality-c
conclusion: cardinality-at-most-2-to-c
axioms: []
status: lean
lean: TopologyByExample.cardinalityContinuum_atMost
lean_proof: TopologyByExample.cardinalityContinuum_atMost h1
---
## Statement

Every space of cardinality $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Apply Cantor's theorem to $\mathfrak{c}$. $\blacksquare$
