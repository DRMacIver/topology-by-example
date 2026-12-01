---
name: Finite products preserve cardinality smaller than continuum
kind: transfer
operator: product
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.prod_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2
---
## Statement

The product of two spaces each smaller than the continuum is smaller than the continuum.

## Proof

If the two cardinalities are finite, their product is finite. Otherwise their product is at most their maximum, which is smaller than $\mathfrak c$. $\blacksquare$
