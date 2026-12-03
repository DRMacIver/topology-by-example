---
name: An open extension preserves continuum cardinality
kind: transfer
operator: open-extension
rule: all-implies
property: cardinality-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.openExtension
lean_proof: TopologyByExample.ExactCardinalityTransfers.openExtension h1
---
## Statement

The [open extension](../operators/open-extension.md) of a space of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) also has cardinality $\mathfrak{c}$.

## Proof

The open extension adds a single point, and $\mathfrak{c} + 1 = \mathfrak{c}$ since $\mathfrak{c}$ is infinite. $\blacksquare$
