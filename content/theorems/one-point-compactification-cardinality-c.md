---
name: A one-point compactification preserves continuum cardinality
kind: transfer
operator: one-point-compactification
rule: all-implies
property: cardinality-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.onePoint
lean_proof: TopologyByExample.ExactCardinalityTransfers.onePoint h1
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a space of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) also has cardinality $\mathfrak{c}$.

## Proof

The one-point compactification adds a single point, and $\mathfrak{c} + 1 = \mathfrak{c}$ since $\mathfrak{c}$ is infinite. $\blacksquare$
