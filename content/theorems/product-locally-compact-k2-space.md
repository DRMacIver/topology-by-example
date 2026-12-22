---
name: Products of $k_2$-spaces with a locally compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.locally-compact, ~arg1.k2-space, ~arg2.k2-space, result.k2-space]
  - [~arg1.k2-space, ~arg2.locally-compact, ~arg2.k2-space, result.k2-space]
status: lean
lean: TopologyByExample.compactlyGenerated_prod_locallyCompact_left
lean_proof: >-
  ⟨fun h k l ↦ @TopologyByExample.compactlyGenerated_prod_locallyCompact_left X Y _ _ h k l,
  fun h k l ↦ @TopologyByExample.compactlyGenerated_prod_locallyCompact_right X Y _ _ h k l⟩
---
## Statement

If $X$ and $Y$ are [$k_2$-spaces](../properties/k2-space.md) and one of them is
[locally compact](../properties/locally-compact.md), then the [product](../operators/product.md) $X\times Y$ is a
$k_2$-space.

## Proof

Suppose that $X$ is locally compact. Let $A\subseteq X\times Y$ be a set whose preimage under each continuous map from a
compact Hausdorff space is closed, and let $(x,y)\notin A$. The set $\{u\in X:(u,y)\in A\}$ has closed preimages under
continuous maps from compact Hausdorff spaces, so it is closed. Since $X$ is locally compact, there is a compact neighbourhood
$L$ of $x$ with $(L\times\{y\})\cap A=\varnothing$. Put
$$
B=\{v\in Y:(u,v)\in A\text{ for some }u\in L\}.
$$
Then $y\notin B$ and $L\times(Y\setminus B)$ is disjoint from $A$, so it suffices to show that $B$ is closed.

Let $g\colon K\to Y$ be continuous with $K$ compact Hausdorff. The set $C=\{(u,k)\in X\times K:(u,g(k))\in A\}$ has closed
preimages under continuous maps from compact Hausdorff spaces, because such a map $f$ to $X\times K$ gives the map
$(\mathrm{id}\times g)\circ f$ to $X\times Y$. As
[$X\times K$ is a $k_2$-space](product-k2-space-locally-compact-t2.md), the set $C$ is closed. The set $g^{-1}(B)$ is the
projection to $K$ of the closed subset $C\cap(L\times K)$ of $L\times K$. It is closed since $L$ is compact. Thus $B$ is closed,
as $Y$ is a $k_2$-space. The other case follows by interchanging the factors. $\blacksquare$
