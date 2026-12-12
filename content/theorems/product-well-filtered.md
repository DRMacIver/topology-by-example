---
name: Products of well-filtered spaces are well-filtered
kind: transfer
operator: product
rule: all-implies
property: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_prod
---
## Statement

The [product](../operators/product.md) of two
[well-filtered](../properties/well-filtered.md) spaces is well-filtered.

## Proof

Let $\mathcal K$ be a filtered family of compact saturated subsets of
$X\times Y$. Suppose a closed set $F$ meets every member of $\mathcal K$.
We show that $F$ meets their intersection.

By Zorn's lemma there is a minimal closed subset $A$ of $F$ meeting
every member. Indeed, for any descending chain of such sets, compactness
of each $K\in\mathcal K$ ensures that the intersection of the chain
still meets $K$. Also $A$ is irreducible. If it were a union of two
proper closed subsets, each would miss some member of $\mathcal K$.
A common refinement would miss $A$.

Consider either projection $p$ with target $Z$. For each $K\in\mathcal K$
let $L_K$ be the saturation of $p(K\cap A)$. These sets form a filtered
family of compact saturated sets, since every open cover of a set by
ambient open sets covers its saturation as well. Each $L_K$ meets
$\overline{p(A)}$, so well-filteredness of $Z$ gives a point
$z\in\overline{p(A)}$ belonging to every $L_K$.

For each $K$ there is thus an $a\in K\cap A$ with
$p(a)\in\overline{\{z\}}$. The closed set
$A\cap p^{-1}(\overline{\{z\}})$ meets every $K$ and hence equals $A$.
It follows that $\overline{p(A)}=\overline{\{z\}}$.

Let $q$ be the pair of points obtained from the two projections. Every
open rectangle about $q$ meets $A$, since each of its two coordinate
conditions separately meets $A$ and $A$ is irreducible. Thus $q\in A$.
Furthermore $A\subseteq\overline{\{q\}}$ by the two coordinate closure
equalities. Each $K$ meets $A$ and is saturated, so it contains $q$.
This proves the claim. $\blacksquare$
