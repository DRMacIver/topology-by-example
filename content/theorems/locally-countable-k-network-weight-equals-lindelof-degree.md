---
name: '$k$-network weight equals Lindelöf degree under local countable $k$-networks'
kind: general
concerns: {properties: [locally-countable-k-network, countable-k-network, lindelof]}
status: lean
lean: TopologyByExample.Cardinals.kNetworkWeight_eq_lindelofDegree_of_local
---
## Statement

If $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md),
its $k$-network weight equals its Lindelöf degree $L(X)$, with both
cardinals taken to be at least $\aleph_0$.

## Proof

Choose a neighbourhood with a countable $k$-network at every point.
The interiors cover $X$, so at most $L(X)$ of them suffice.
[Combine the corresponding $k$-networks](combining-countable-k-networks-on-neighbourhoods.md)
to get a $k$-network for $X$. Its size is at most
$L(X)\cdot\aleph_0=L(X)$.

For the reverse inequality, take any $k$-network and any open cover
of $X$. For each network member contained in some member of the cover,
choose one such covering set. Every point belongs to a network member
contained in some covering set, by the $k$-network property applied
to its singleton. The chosen sets therefore cover $X$. $\blacksquare$
