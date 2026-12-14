---
name: Uniform cones preserve closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: uniform-cone
rule: all-implies
property: closed-discrete-continuum
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_uniformCone
lean_proof: "TopologyByExample.GapTransfers.closedDiscreteContinuum_uniformCone h1"
---
## Statement

If $X$ [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does its [uniform cone](../operators/uniform-cone.md).

## Proof

$X$ embeds as the closed base of its uniform cone. $\blacksquare$
