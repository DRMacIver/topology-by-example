---
name: Density of countable-dimensional spaces of countable spread
kind: implication
hypotheses: [countable-dimensional, countable-spread]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.SpreadDensity.dimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
space of [countable spread](../properties/countable-spread.md) has
[density at most the continuum](../properties/density-at-most-c.md).

## Proof

Write $X$ as a countable union of zero-dimensional subspaces. Each has
countable spread, since every discrete subset of a subspace is discrete
in $X$. Each is also R₁, since a clopen set and its complement separate
any two distinguishable points. Choose a [dense set of size at most
$\mathfrak c$](r1-countable-spread-implies-density-at-most-c.md) in
each subspace. Their union is dense in $X$ and still has size at most
$\mathfrak c$. $\blacksquare$
