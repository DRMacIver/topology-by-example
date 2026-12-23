---
name: Products of Baire spaces with second countable Baire spaces
kind: transfer
operator: product
clauses:
  - [~arg1.second-countable, ~arg1.baire, ~arg2.baire, result.baire]
exchange: true
status: lean
lean: TopologyByExample.LiphamPortProducts.baire_prod
lean_proof: "fun _ _ _ ↦ TopologyByExample.LiphamPortProducts.baire_prod"
---
## Statement

The [product](../operators/product.md) of a [second countable](../properties/second-countable.md)
[Baire space](../properties/baire.md) $X$ and a Baire space $Y$ is a Baire space.

The same holds with the two factors exchanged.

## Proof

Let $O_0,O_1,\ldots$ be dense open subsets of $X\times Y$, and let $U\subseteq X$ and $V\subseteq Y$
be nonempty open sets. Let $B_0,B_1,\ldots$ be the nonempty members of a countable base of $X$. The
set
$$
D_{n,i}=\{y\in Y:(x,y)\in O_n\text{ for some }x\in B_i\}
$$
is the projection of the open set $O_n\cap(B_i\times Y)$, so it is open. It is dense, since $O_n$
meets $B_i\times W$ for every nonempty open $W\subseteq Y$. As $Y$ is a Baire space, some $y\in V$
lies in all $D_{n,i}$. For each $n$ the open set $\{x\in X:(x,y)\in O_n\}$ then meets every $B_i$,
so it is dense in $X$. As $X$ is a Baire space, some $x\in U$ lies in all these sets. The point
$(x,y)$ belongs to $U\times V$ and to every $O_n$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
