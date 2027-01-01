---
name: 'Countable $cs^*$-character and countable $k$-networks on countable spaces'
kind: general
concerns:
  properties: [countable, countable-k-network]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.countableCsStar_iff_countableKNetwork
---
## Statement

A [countable space](../properties/countable.md) $X$ has
[countable $cs^*$-character](transversal-network-tests.md) if and
only if it has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

*From local networks to a $k$-network.* For each $x\in X$ take a
countable [$cs^*$-network](transversal-network-full.md) at $x$.
Put all these families together and include every finite subset
of $X$. The resulting family $\mathcal N$ is countable.

Let $K\subseteq U$ with $K$ compact and $U$ open. For each infinite
$S\subseteq K$, take a sequence of distinct points of $S$. Since
[countable compact spaces are sequentially compact](compact-countable-implies-sequentially-compact.md),
some subsequence converges to a point $x\in K$. Its range is an
infinite set converging to $x$. The network at $x$ gives a member
of $\mathcal N$ inside $U$ meeting this range infinitely.

Apply the [finite union lemma](transversal-infinite-hits.md)
to the members of $\mathcal N$ contained in $U$. Finitely many
cover all but finitely many points of $K$. The
uncovered set is itself a member of $\mathcal N$ inside $U$.
Adding it completes the required cover.

*From a $k$-network to local networks.* A
[countable $k$-network gives countable $cs^*$-character](countable-k-network-cs-star.md)
on every space. $\blacksquare$
