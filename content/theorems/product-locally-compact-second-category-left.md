---
name: A nonempty locally compact Hausdorff left factor preserves second category
kind: transfer
operator: product
clauses:
  - [~arg1.locally-compact, ~arg1.t2, ~arg2.second-category, result.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.not_isMeagre_univ_prod_of_locallyCompact_left
lean_proof: "fun h k ↦ @TopologyByExample.not_isMeagre_univ_prod_of_locallyCompact_left X Y _ _ _ h k"
---
## Statement

Let $X$ be nonempty, [locally compact](../properties/locally-compact.md) and
[Hausdorff](../properties/t2.md). If $Y$ is
[of second category](../properties/second-category.md), so is $X\times Y$.

## Proof

Let $U_0,U_1,\ldots$ be dense open subsets of $X\times Y$. We seek a point
common to them all.

Start with the single open set $Y$, labelled by a compact neighbourhood of
some point of $X$. At each stage we have a pairwise disjoint family of
nonempty open subsets $V$ of $Y$ with dense union, each labelled by a
compact set $K_V\subseteq X$ with nonempty interior.

At stage $n$ choose a maximal pairwise disjoint family of nonempty open
sets $W$, each contained in some $V$ and admitting a compact label $K_W$
with nonempty interior such that
$$
K_W\subseteq K_V,\qquad K_W\times W\subseteq U_n.
$$
Such a family exists by Zorn's lemma, since unions of chains preserve
pairwise disjointness. Its union is dense. Indeed, any nonempty open set
$O$ in $Y$ meets some $V$. The intersection of $U_n$ with
$\operatorname{int}(K_V)\times(O\cap V)$ contains a nonempty open
rectangle $A\times W$. A compact neighbourhood of a point of $A$ lying
inside $A$ serves as the label for $W$. If $O$ missed the entire family,
we could therefore enlarge it.

Since $Y$ is of second category, some $y$ belongs to the union at every
stage. The unique sets containing $y$ have nested nonempty compact labels.
These labels are closed since $X$ is Hausdorff, so compactness of the first
gives a point $x$ in all of them. Then $(x,y)$ lies in every $U_n$.
$\blacksquare$
