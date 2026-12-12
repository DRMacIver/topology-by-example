---
name: A cofinite-point extension is core-compact iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.CofinitePoint.coreCompactSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

Suppose $X$ is core-compact and $U$ is open in the extension. If $U$
contains the new point then it is [compact](cofinite-point-compact.md),
so $U\ll U$. Otherwise it is open in $X$. For any $x\in U$, take
an open neighbourhood $V\ll U$ in $X$. It remains open in the extension,
and every open cover of $U$ in the extension restricts to one in $X$,
so finitely many members cover $V$.

Conversely, for $x\in U$ with $U$ open in $X$, the set $U$ is also
open in $E(X)$. If the extension is core-compact, take a neighbourhood
$V\ll U$ there. It works in $X$ as well since $V\subseteq X$ and every
open cover in $X$ consists of open sets of the extension. $\blacksquare$
