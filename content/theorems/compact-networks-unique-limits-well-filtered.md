---
name: 'Well-filteredness from countable networks on compact subspaces'
kind: general
concerns:
  properties: [countable-network, compact, unique-sequential-limits, well-filtered]
status: lean
lean: TopologyByExample.SequentialNetwork.filtered
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and every compact subspace has a [countable network](../properties/countable-network.md).
Then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

Each compact set $K$ is
[sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).
It is therefore sequentially closed in $X$. Indeed, if a sequence
in $K$ converges in $X$, pass to a subsequence converging in $K$.
The two limits agree.

Let $\mathcal K$ be a nonempty filtered family of compact saturated
sets and let $U$ be open. Suppose no member is contained in $U$.
Fix $K_0\in\mathcal K$ and work in the compact subspace
$C=K_0\setminus U$. The sets $C\cap K$, for $K\in\mathcal K$, are
sequentially closed in $C$. They have the finite intersection property
since any finite list of members together with $K_0$ contains a
common smaller member, which meets $X\setminus U$. As $C$ is also
sequentially compact with a countable network, their
[intersection is nonempty](countable-network-sequentially-closed-intersection.md).
Thus $\bigcap\mathcal K$ is not contained in $U$. $\blacksquare$
