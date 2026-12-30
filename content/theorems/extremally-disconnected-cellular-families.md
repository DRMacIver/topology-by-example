---
name: 'From disjoint open sets to closed discrete sets'
kind: general
concerns:
  properties: [extremally-disconnected, countable-chain-condition, countable-extent, meta-lindelof, t1]
status: lean
lean: TopologyByExample.ExtremalExtent.cellular
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md),
[extremally disconnected](../properties/extremally-disconnected.md),
and every open subspace is [meta-Lindelöf](../properties/meta-lindelof.md).
For every uncountable family $\mathcal A$ of pairwise disjoint
nonempty open sets, there is a set $E\subseteq\bigcup\mathcal A$ of
size $|\mathcal A|$ which is closed and discrete in $X$ and has at
most one point in each member of $\mathcal A$.

## Proof

Choose one point from each open set. Partition the chosen points
arbitrarily into two parts. The corresponding unions of open sets
are disjoint, so by extremal disconnectedness their closures are
disjoint. The two parts therefore have disjoint closures as well.
The [closed discrete subset theorem](closed-discrete-subsets-of-separated-families.md)
gives a set $E$ of $|\mathcal A|$ chosen points which is closed and
discrete in $X$. A member of $\mathcal A$ contains no point chosen
from another member, so it contains at most one point of $E$. $\blacksquare$
