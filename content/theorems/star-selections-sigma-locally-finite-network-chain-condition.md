---
name: 'Star selections and the countable chain condition for spaces with a network'
kind: general
concerns:
  properties: [star-lindelof, strongly-star-lindelof, locally-ccc, sigma-locally-finite-network, countable-chain-condition]
status: lean
lean: TopologyByExample.StarCover.ccc_of_network
---
## Statement

Suppose every nonempty open set in $X$ contains the closure of a point,
and $X$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Then $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if either of the following holds.

* $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
* $X$ is [star-Lindelöf](../properties/star-lindelof.md) and
  [locally ccc](../properties/locally-ccc.md).

## Proof

Let $\mathcal B$ be a pairwise disjoint family of nonempty open sets.
There are [closed sets $F_n$ inside the union](sigma-locally-finite-network-closed-sets-meeting-disjoint-opens.md)
such that each member of $\mathcal B$ meets some $F_n$. Fix $n$.

In the first case, add $X\setminus F_n$ to $\mathcal B$ and choose a
countable set of points whose star covers $X$. Each point of $F_n$
must belong to a member of $\mathcal B$ meeting the chosen set.
By disjointness there are only countably many such members.

In the second case, each point has a neighbourhood satisfying the
countable chain condition. Members of $\mathcal B$ meeting this
neighbourhood have distinct, disjoint nonempty open traces there.
Thus $\mathcal B$ is locally countable, and a
[countable subfamily covers $F_n$](star-lindelof-locally-countable-cover.md).

In either case a countable subfamily covers $F_n$. Disjointness forces
it to include every member meeting $F_n$. Taking the union of these
subfamilies over all $n$ shows that $\mathcal B$ is countable.
$\blacksquare$
