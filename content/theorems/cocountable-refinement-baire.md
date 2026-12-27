---
name: 'Cocountable refinements of crowded Baire T₁ spaces are Baire'
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.baire, ~arg1.t1, arg1.has-isolated-point, result.baire]
status: lean
lean: TopologyByExample.CocountableRefinement.baireSpace
lean_proof: >-
  fun hb ht ↦ or_iff_not_imp_left.mpr TopologyByExample.CocountableRefinement.baireSpace
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md).
Then its [cocountable refinement](../operators/cocountable-refinement.md)
is Baire.

## Proof

We first show that any dense open set $W$ of the refinement contains
a dense $G_\delta$ of $X$. Take a maximal pairwise disjoint family of
nonempty open subsets $U$ of $X$ for which $U\setminus W$ is countable.
Its union is dense. Indeed, any nonempty open set of $X$ meets $W$
in a set containing some nonempty basic refined open $U\setminus C$.
Intersecting $U$ with the given open set, we get a candidate member
of our family, which must meet the union by maximality.

For each member $U$ take a sequence $x_{U,n}$ containing all points
of $U\setminus W$, filling any unused terms with a point of $U$.
For each $n$ the set
$$
A_n=\bigcup_U (U\setminus\{x_{U,n}\})
$$
is open dense in $X$, since no point is isolated. Every point of
$\bigcap_n A_n$ belongs to just one member $U$ of the family, hence
avoids every term of its sequence and belongs to $W$.

Now given a sequence of dense refined open sets, intersect the dense
$G_\delta$ sets just obtained. This intersection meets each nonempty
basic $V\setminus C$, since we may intersect further with the dense
open complements of the countably many points of $C$ and use the
Baire property in $V$ as an open subset of $X$. $\blacksquare$
