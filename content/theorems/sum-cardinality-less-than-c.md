---
name: Finite sums preserve cardinality smaller than continuum
kind: transfer
operator: sum
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.sum_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.sum_less h1 h2
---
## Statement

The sum of two spaces each smaller than the continuum is smaller than the continuum.

## Proof

If the two cardinalities are finite, their sum is finite. Otherwise their sum is at most their maximum, which is smaller than $\mathfrak c$. $\blacksquare$
