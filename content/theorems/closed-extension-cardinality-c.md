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

The [closed extension](../operators/closed-extension.md) of a space of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) also has cardinality $\mathfrak{c}$.

## Proof

The closed extension adjoins one point, and since $\mathfrak{c}$ is infinite, $|X^+| = |X| + 1 = \mathfrak{c} + 1 = \mathfrak{c}$. $\blacksquare$
