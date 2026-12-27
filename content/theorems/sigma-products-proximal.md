---
name: 'Proximality for downward closed families of countable supports'
kind: general
concerns: {properties: [proximal, w-space]}
status: lean
lean: TopologyByExample.WeakProduct.Games.proximal_of_supports
---
## Statement

Suppose all $X_i$ are [proximal](../properties/proximal.md).
Choose $b\in\prod_i X_i$ and write $S(x)=\{i:x_i\ne b_i\}$. For
any family $\mathcal F$ of countable subsets of the index set
closed under taking subsets, the subspace
$\{x:S(x)\in\mathcal F\}$ is proximal.

## Proof

*Controlling convergence at the centre.* In each factor choose a
compatible uniformity and a winning strategy. Run in parallel a
winning [neighbourhood strategy](proximal-implies-w-space.md) at
$b_i$, using the same finite sequence of points. When its next
move is $V$, intersect the prescribed entourage with
$$
  \{(u,v):v=b_i\ \Longrightarrow\ u\in V\}.
$$
This is an entourage, since it contains the inverse of an entourage
whose ball at $b_i$ lies in $V$. Strengthening the moves preserves
the original win. Moreover, if $b_i$ lies in every resulting ball,
the sequence follows the neighbourhood strategy and converges to
$b_i$.

*Playing in the product.* Restrict the product uniformity to the
given subspace. For every possible reply $x$ write its support as
an increasing union of finite sets $T_n(x)$. In round $n$ start
the strengthened strategies on the coordinates in
$\bigcup_{j<n}T_n(x^j)$, where $x^j$ are the earlier replies. As
in the [neighbourhood game](sigma-products-w-spaces.md), continue
all previous plays on their own tails and intersect the finitely
many inverse images of the current entourages.

If $z$ belongs to every resulting ball, then in each coordinate
ever used, $z_i$ belongs to every ball in a full tail play.
The coordinate replies therefore converge, and if $z_i=b_i$ take
$b_i$ as their limit. In unused coordinates every reply already
equals $b_i$. Thus there is a product limit $y$ with
$S(y)\subseteq S(z)$. It belongs to the subspace by downward
closure, giving the required win. $\blacksquare$
