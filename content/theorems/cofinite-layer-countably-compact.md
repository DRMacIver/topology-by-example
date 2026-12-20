---
name: 'A cofinite layer extension is countably compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.CofiniteLayer.countablyCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[countably compact](../properties/countably-compact.md) if and only if $X$ is countably compact.

## Proof

*From $X$ to $L(X)$.* If $X$ is countably compact, any countable open
cover of $L(X)$ has a finite subfamily covering $X$. Finitely many
more members cover the [compact added layer](cofinite-layer-compact-trace.md).

*From $L(X)$ to $X$.* Enlarge each member of a countable open cover of
$X$ by the added layer $D$ and include $D$ itself. A finite subcover of
$L(X)$ restricts to a finite subcover of $X$ after discarding the empty
trace. $\blacksquare$
