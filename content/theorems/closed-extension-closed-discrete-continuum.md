---
name: Closed extensions preserve closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: closed-extension
rule: all-implies
property: closed-discrete-continuum
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_closedExtension
lean_proof: "TopologyByExample.GapTransfers.closedDiscreteContinuum_closedExtension h1"
---
## Statement

If $X$ [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does its [closed extension](../operators/closed-extension.md).

## Proof

$X$ embeds as a closed subspace of its closed extension. $\blacksquare$
