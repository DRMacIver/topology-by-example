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

The [one-point compactification](../operators/one-point-compactification.md) of a space of [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) also has cardinality less than $\mathfrak{c}$.

## Proof

The one-point compactification adds a single point. For every cardinal $\kappa < \mathfrak{c}$, we have $\kappa + 1 < \mathfrak{c}$: it is finite if $\kappa$ is finite, and equals $\kappa$ if $\kappa$ is infinite. $\blacksquare$
