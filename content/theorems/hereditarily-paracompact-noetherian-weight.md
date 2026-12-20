---
name: A weight bound from countability of Noetherian subspaces
kind: general
concerns:
  properties: [hereditarily-paracompact, countable-pi-character, countable-chain-condition, cardinality-at-most-c, noetherian, countable, weight-at-most-c]
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.weight_of_countable_noetherian
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md)
with [countable $\pi$-character](../properties/countable-pi-character.md),
the [countable chain condition](../properties/countable-chain-condition.md)
and [cardinality at most the continuum](../properties/cardinality-at-most-c.md).
If every [Noetherian](../properties/noetherian.md) subspace is
[countable](../properties/countable.md), then $X$ has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

The union $\mathcal B$ of countable local $\pi$-bases at the points of
$X$ has size at most $\mathfrak c$. Every nonempty open set contains
a member of $\mathcal B$. For each open $V$, take a maximal pairwise
disjoint family of members of $\mathcal B$ contained in $V$. It is
countable, and its union is dense in $V$ by maximality. Thus there
are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ possibilities for
$\overline V$.

Consider all sets $\operatorname{int}(\overline V\setminus C)$ for
$V$ open and $C$ countable. There are at most $\mathfrak c$ of them
since $X$ has at most $\mathfrak c$ countable subsets. To see that
they form a base, take $x\in U$ with $U$ open. Choose an open
neighbourhood $V$ of $x$ such that
[$\overline V\setminus U$ is Noetherian](hereditarily-paracompact-shrinking.md).
Taking $C=\overline V\setminus U$, which is countable by hypothesis,
gives
$$
x\in V\cap U\subseteq\operatorname{int}(\overline V\setminus C)\subseteq U.
$$
$\blacksquare$
