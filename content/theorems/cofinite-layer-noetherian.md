---
name: 'A cofinite layer extension is Noetherian if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.CofiniteLayer.noetherianSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

By the [compactness criterion](cofinite-layer-compact-trace.md), all
subsets of $L(X)$ are compact if and only if all their traces on $X$ are
compact. These traces include every subset of $X$. $\blacksquare$
