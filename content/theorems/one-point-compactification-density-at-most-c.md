---
name: The one-point compactification has density at most continuum iff the space does
kind: transfer
operator: one-point-compactification
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.SmallDensity.onePoint
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $X^*$ has
[density at most continuum](../properties/density-at-most-c.md) if and only if $X$ does.

## Proof

*From $X$ to $X^*$.* Let $D$ be dense in $X$ with $|D|\leq\mathfrak c$.
Then $D\cup\{\infty\}$ has size at most $\mathfrak c$ and meets every
nonempty open set in $X^*$, since any such set missing $\infty$ is open in $X$.

*From $X^*$ to $X$.* Every open set in $X$ is open in $X^*$.
Intersecting a dense set of size at most $\mathfrak c$ with $X$ therefore
gives a dense subset of $X$ of size at most $\mathfrak c$. $\blacksquare$
