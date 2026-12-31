---
name: Strong Fréchet selection after adding a cofinite layer
kind: transfer
operator: cofinite-layer
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.CofiniteLayer.stronglyFrechetUrysohn_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md)
of $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The [selection argument for a countable cofinite layer](countable-cofinite-layer-strongly-frechet-urysohn.md)
applies to any size of layer. In particular it applies when the layer
has cardinality $\mathfrak c$. $\blacksquare$
