---
name: A disjoint sum of two spaces each of cardinality at most $2^{\mathfrak{c}}$
  also has cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: sum
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_sum
lean_proof: TopologyByExample.cardinalityAtMostTwoToContinuum_sum h1 h2
---
## Statement

A disjoint sum of two spaces each of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Put $\kappa=2^{\mathfrak{c}}$. The cardinality of the sum is at most $\kappa+\kappa=\kappa$. $\blacksquare$
