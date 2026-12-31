---
name: 'Separable hereditarily connected spaces without a generic point have countable $\pi$-weight'
kind: implication
hypotheses: [hereditarily-connected, separable, ~has-generic-point]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.GenericPiBase.small
---
## Statement

Every [separable](../properties/separable.md)
[hereditarily connected](../properties/hereditarily-connected.md)
space without a [generic point](../properties/has-generic-point.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Choose a countable dense subset $D$. Since no $d\in D$ is a
generic point, we can choose a nonempty open set $V_d$ missing $d$. Any nonempty open set $U$
contains some $d\in D$. The open sets form a chain under inclusion
and $U$ is not contained in $V_d$. Thus $V_d\subseteq U$,
and the sets $V_d$ form a countable $\pi$-base. $\blacksquare$

Such a space is also meagre in itself. It is
[hyperconnected](hereditarily-connected-implies-hyperconnected.md), so if
it were of [second category](../properties/second-category.md) it would
have a [generic point](hyperconnected-countable-pi-weight-second-category-generic.md).
