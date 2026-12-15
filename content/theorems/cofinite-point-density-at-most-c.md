---
name: The cofinite-point extension has density at most continuum iff the space does
kind: transfer
operator: cofinite-point
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.SmallDensity.cofinitePoint
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[density at most continuum](../properties/density-at-most-c.md) if and only if $X$ does.

## Proof

*From $X$ to $E(X)$.* Let $D$ be dense in $X$ with $|D|\leq\mathfrak c$.
Then $D\cup\{p\}$ has size at most $\mathfrak c$ and meets every
nonempty open set in $E(X)$, since any such set missing $p$ is open in $X$.

*From $E(X)$ to $X$.* Every open set in $X$ is open in $E(X)$.
Intersecting a dense set of size at most $\mathfrak c$ with $X$ therefore
gives a dense subset of $X$ of size at most $\mathfrak c$. $\blacksquare$
