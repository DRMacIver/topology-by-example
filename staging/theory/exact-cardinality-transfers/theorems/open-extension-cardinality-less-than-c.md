---
name: An open extension preserves cardinality smaller than continuum
kind: transfer
operator: open-extension
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.openExtension_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.openExtension_less h1
---
## Statement

The open extension of a space with cardinality smaller than continuum also has cardinality smaller than continuum.

## Proof

The construction adds one point. For $\kappa<\mathfrak c$, one has $\kappa+1<\mathfrak c$: it is finite if $\kappa$ is finite, and equals $\kappa$ otherwise. $\blacksquare$
