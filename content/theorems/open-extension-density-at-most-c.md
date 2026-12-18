---
name: The open extension has density at most continuum iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.SmallDensity.openExtension
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has
[density at most continuum](../properties/density-at-most-c.md) if and only if $X$ does.

## Proof

*From $X$ to $X^{\triangledown}$.* Let $D$ be dense in $X$ with $|D|\leq\mathfrak c$.
Then $D\cup\{p\}$ has size at most $\mathfrak c$ and meets every
nonempty open set in $X^{\triangledown}$, since any such set missing $p$ is open in $X$.

*From $X^{\triangledown}$ to $X$.* Every open set in $X$ is open in $X^{\triangledown}$.
Intersecting a dense set of size at most $\mathfrak c$ with $X$ therefore
gives a dense subset of $X$ of size at most $\mathfrak c$. $\blacksquare$
