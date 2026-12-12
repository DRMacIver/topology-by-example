---
name: A cofinite-point extension is sober iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: sober
status: lean
lean: TopologyByExample.CofinitePoint.soberSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[sober](../properties/sober.md) if and only if $X$ is sober.

## Proof

Sobriety passes to open subspaces, so it passes from $E(X)$ to $X$.

Conversely, suppose $X$ is sober. Then $E(X)$ is
[T₀](cofinite-point-t0.md). Let $F$ be an irreducible closed subset
of $E(X)$. If $F$ misses $X$, it consists of the new point alone,
which is its generic point. Otherwise $F\cap X$ is a nonempty open
subset of $F$, hence irreducible and dense in $F$. It is closed in $X$,
so it has a generic point $x$ in $X$. The closure of $\{x\}$ in $E(X)$
contains $F\cap X$ and is contained in $F$, hence equals $F$. $\blacksquare$
