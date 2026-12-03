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

The [open extension](../operators/open-extension.md) of a space of [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) also has cardinality less than $\mathfrak{c}$.

## Proof

The open extension adds a single point. For every cardinal $\kappa < \mathfrak{c}$, we have $\kappa + 1 < \mathfrak{c}$: it is finite if $\kappa$ is finite, and equals $\kappa$ if $\kappa$ is infinite. $\blacksquare$
