---
name: A countable π-base for a chain of open sets
kind: implication
hypotheses: [hereditarily-connected, separable, ~has-generic-point]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.GenericPiBase.small
---
## Statement

Every separable [hereditarily connected](../properties/hereditarily-connected.md)
space without a generic point has countable $\pi$-weight.

## Proof

Choose a countable dense subset $D$. For each $d\in D$ choose a
nonempty open set $V_d$ missing $d$. Any nonempty open set $U$
contains some $d\in D$. The open sets form a chain under inclusion
and $U$ is not contained in $V_d$. Thus $V_d\subseteq U$.

In particular, such a space is meagre in itself by
[hyperconnectedness](hereditarily-connected-implies-hyperconnected.md)
and the [generic point criterion](hyperconnected-countable-pi-weight-second-category-generic.md). $\blacksquare$
