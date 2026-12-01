---
name: A one-point compactification preserves cardinality smaller than continuum
kind: transfer
operator: one-point-compactification
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.onePoint_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.onePoint_less h1
---
## Statement

The one-point compactification of a space with cardinality smaller than continuum also has cardinality smaller than continuum.

## Proof

The construction adds one point. For $\kappa<\mathfrak c$, one has $\kappa+1<\mathfrak c$: it is finite if $\kappa$ is finite, and equals $\kappa$ otherwise. $\blacksquare$
