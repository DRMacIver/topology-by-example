---
name: Normal spaces of countable spread are collectionwise normal
kind: implication
hypotheses: [normal, countable-spread]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormal_of_spread
---
## Statement

Every [normal](../properties/normal.md) space of
[countable spread](../properties/countable-spread.md) is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $\mathcal F$ be a discrete family of closed sets. Pick a point in
each nonempty member. Each point has a neighbourhood meeting at most
one member, so the chosen points form a discrete subspace. Thus
$\mathcal F$ is countable.

Index the members by distinct natural numbers. For each $F_n$, the
union of the other members is closed by local finiteness. Take disjoint
open neighbourhoods $U_n$ of $F_n$ and $V_n$ of that union. Then
$$
U_n\cap\bigcap_{j<n}V_j
$$
is an open neighbourhood of $F_n$, where the intersection is over the
earlier indices used. Two such neighbourhoods are disjoint because at
the earlier index they lie on opposite sides of the separation.
$\blacksquare$
