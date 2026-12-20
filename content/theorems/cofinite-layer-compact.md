---
name: 'A cofinite layer extension is compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.CofiniteLayer.compactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[compact](../properties/compact.md) if and only if $X$ is compact.

## Proof

Apply the [compactness criterion](cofinite-layer-compact-trace.md)
to the entire extension, whose trace is $X$. $\blacksquare$
