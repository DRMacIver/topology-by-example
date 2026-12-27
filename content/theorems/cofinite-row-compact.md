---
name: 'Compactness of a cofinite row extension'
kind: transfer
operator: cofinite-row
rule: iff-all
property: compact
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CofiniteRow.compact_iff
---
## Statement

For nonempty $X$, the [cofinite row extension](../operators/cofinite-row.md)
is [compact](../properties/compact.md) if and only if $X$ is.

## Proof

Choose $x\in X$. The row converges to $x$, so together with $x$ it
forms a compact subspace. If $X$ is compact, the extension is thus
a union of two compact sets and is compact. The converse follows since
$X$ is closed in the extension. $\blacksquare$
