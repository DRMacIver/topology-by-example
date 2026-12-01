---
name: A closed extension preserves continuum cardinality
kind: transfer
operator: closed-extension
rule: all-implies
property: cardinality-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.closedExtension
lean_proof: TopologyByExample.ExactCardinalityTransfers.closedExtension h1
---
## Statement

The closed extension of a space with continuum cardinality also has continuum cardinality.

## Proof

The construction adds one point. Since $\mathfrak c$ is infinite, $\mathfrak c+1=\mathfrak c$. $\blacksquare$
