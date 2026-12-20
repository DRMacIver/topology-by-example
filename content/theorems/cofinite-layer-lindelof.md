---
name: 'A cofinite layer extension is Lindelöf if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.CofiniteLayer.lindelofSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

*From $X$ to $L(X)$.* If $X$ is Lindelöf, any open cover of $L(X)$
has a countable subfamily covering $X$. The added layer is
[compact](cofinite-layer-compact-trace.md), so finitely many more
members suffice.

*From $L(X)$ to $X$.* Enlarge each member of an open cover of $X$ by
the added layer $D$ and include $D$ itself in the cover. A countable
subcover of $L(X)$ restricts to a countable subcover of $X$ after
discarding the empty trace. $\blacksquare$
