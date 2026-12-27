---
name: "Rectangles from countable $k$-networks"
kind: general
concerns: {properties: [countable-k-network, regular, k1-hausdorff]}
status: lean
lean: TopologyByExample.CountableKNetwork.prod_of_compact_regular
---
## Statement

Suppose $X$ and $Y$ have [countable $k$-networks](../properties/countable-k-network.md)
and every compact subspace of $X\times Y$ is [regular](../properties/regular.md).
Then $X\times Y$ has a countable $k$-network.

## Proof

Take all rectangles with sides in the two networks. Let $K\subseteq U$
where $K$ is compact and $U$ is open. Given $p\in K$, take an open
rectangle $V\times W$ containing $p$ inside $U$. By regularity of $K$
choose a closed neighbourhood $L$ of $p$ in $K$ inside $V\times W$.

The projections of $L$ are compact. Cover them by finitely many members
of the two networks inside $V$ and $W$ respectively. The resulting
rectangles cover $L$ inside $U$. Since finitely many such neighbourhoods
$L$ suffice to cover $K$, the rectangles form a $k$-network. $\blacksquare$
