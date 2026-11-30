---
name: Every space of cardinality less than the continuum has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- cardinality-less-than-c
conclusion: cardinality-at-most-2-to-c
axioms: []
status: lean
lean: TopologyByExample.cardinalityLessThanContinuum_atMost
lean_proof: TopologyByExample.cardinalityLessThanContinuum_atMost h1
---
## Statement

Every space of cardinality less than the continuum has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Cantor's theorem gives $\mathfrak{c}<2^{\mathfrak{c}}$, so the result follows by transitivity. $\blacksquare$
