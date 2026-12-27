---
name: 'Countable compactness of a cofinite row extension'
kind: transfer
operator: cofinite-row
rule: iff-all
property: countably-compact
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CofiniteRow.countablyCompact_iff
---
## Statement

For nonempty $X$, the [cofinite row extension](../operators/cofinite-row.md)
is [countably compact](../properties/countably-compact.md)
if and only if $X$ is.

## Proof

For $x\in X$ the row together with $x$ is compact, since the row
converges to $x$. When $X$ is countably compact a countable open cover
of the extension yields finite subcovers of $X$ and of this compact
set. Together they cover the extension. Conversely countable compactness
passes to the closed subspace $X$. $\blacksquare$
