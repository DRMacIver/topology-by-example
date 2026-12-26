---
name: Products of spaces with countable $k$-networks when one factor is R₁
kind: transfer
operator: product
exchange: true
clauses:
  - [~arg1.countable-k-network, ~arg2.countable-k-network, ~arg2.r1, result.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.product_of_r1
---
## Statement

If $X$ and $Y$ both have
[countable $k$-networks](../properties/countable-k-network.md)
and at least one is [R₁](../properties/r1.md), their
[product](../operators/product.md) has a countable $k$-network.

## Proof

First suppose $Y$ is Hausdorff. Take all products of members of the
two networks. We show that these countably many rectangles suffice.

Let $K\subseteq U\subseteq X\times Y$
with $K$ compact and $U$ open. Write $L$ for the projection of $K$
to $Y$. For each $y\in L$ the set $K_y=\{x:(x,y)\in K\}$ is compact.
Choose open $V_y,W_y$ with
$$
K_y\times\{y\}\subseteq V_y\times W_y\subseteq U.
$$
Indeed, cover $K_y\times\{y\}$ by finitely many open rectangles in
$U$ meeting that fibre, then take the union of their first factors
and the intersection of their second factors. Shrink $W_y$ by deleting
the projection of $K\setminus (V_y\times Y)$ to $Y$. This projection
is compact, hence closed, and misses $y$. Now each point of $K$
with second coordinate in $W_y$ has first coordinate in $V_y$.

The space $L$ is compact Hausdorff, so choose for every $y\in L$ a
compact neighbourhood $D_y$ in $L$ contained in $W_y$. Finitely many
of these neighbourhoods cover $L$. For each of them let $C_y$ be
the projection of $K\cap (X\times D_y)$ to $X$. This is a compact
subset of $V_y$. Finitely many network members in $V_y$ cover $C_y$,
and finitely many in $W_y$ cover $D_y$. Their products lie in $U$
and together cover $K$.

For general R₁ spaces $Y$, the Kolmogorov quotient $Q$ is
[Hausdorff](kolmogorov-quotient-r1.md) and has a
[countable $k$-network](kolmogorov-quotient-countable-k-network.md).
Apply the preceding argument to $X\times Q$. Pull back its network
along $X\times Y\to X\times Q$. This gives a $k$-network because
the map takes compact sets to compact sets and every open set of
$X\times Y$ is the inverse image of an open set of $X\times Q$.
Exchanging the factors gives the assertion when $X$ is R₁.
$\blacksquare$
