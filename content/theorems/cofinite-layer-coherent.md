---
name: 'A cofinite layer extension is coherent if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.CofiniteLayer.coherentSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[coherent](../properties/coherent.md) if and only if $X$ is coherent.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is coherent. Both
[compactness](cofinite-layer-compact-trace.md) and
[saturation](cofinite-layer-saturated-trace.md) are detected by the trace
on $X$. Thus the traces of two compact saturated sets in $L(X)$ are
compact and saturated in $X$. Their intersection is compact. It is the
trace of the intersection in $L(X)$, which is therefore compact as well.

*From $L(X)$ to $X$.* Suppose $L(X)$ is coherent. Two compact saturated
sets in $X$ remain compact and saturated in $L(X)$ by the same criteria.
Their intersection is compact there and hence in $X$. $\blacksquare$
