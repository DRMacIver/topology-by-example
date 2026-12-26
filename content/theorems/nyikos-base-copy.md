---
name: The dense copy of a space in its space of filters
kind: general
status: lean
lean: TopologyByExample.Nyikos.Point.denseRange_includeBase
concerns:
  properties: [first-countable]
---
## Statement

Suppose $X$ is [first countable](../properties/first-countable.md).
In every subspace of the [space of filters $P(X)$](nyikos-filters.md)
containing the neighbourhood filters $\mathcal N_x$ of all $x\in X$,
the set of those filters is dense.

## Proof

A basic open set $O(U)$ contains $\mathcal N_x$ exactly when
$x\in\operatorname{int}U$. If it contains any filter in $P(X)$,
that filter contains a nonempty open subset of $U$. Hence
$\operatorname{int}U$ is nonempty and the basic open set meets the
specified set of neighbourhood filters. The same holds in each
subspace containing all those filters. $\blacksquare$
