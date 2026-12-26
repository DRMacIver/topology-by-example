---
name: Countably many compact tests for a countable family of open sets
kind: general
concerns:
  properties: [t2, k1-space, strategically-k-menger, hemicompact]
status: lean
lean: TopologyByExample.CoverGames.compact_tests_of_hausdorff_kOne
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$k_1$-space](../properties/k1-space.md) that is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
For any countable family $\mathcal U$ of open subsets of $X$ there
are compact sets $L_0,L_1,\ldots$ such that for each compact $K$
some $j$ satisfies
$$
  L_j\subseteq U\ \Longrightarrow\ K\subseteq U
  \qquad(U\in\mathcal U).
$$
The sequence $(L_j)$ may depend on $\mathcal U$.

## Proof

Write $X$ as a [countable union of compact sets](k1-strategic-k-menger-sigma-compact.md)
$H_n$. The sets $H_n\setminus U$, for $n\in\mathbb N$ and
$U\in\mathcal U$, form a countable family of compact sets.
Apply [countable cofinality for intersections](k1-t2-compact-intersections.md)
to this family, adjoining the empty set if necessary, and let $L_j$
be the resulting compact sets.

Given $K$, take $j$ such that $L_j$ meets every member of the family
met by $K$. If $K\not\subseteq U$, then some $H_n\setminus U$ meets
$K$, hence also meets $L_j$. Thus $L_j\not\subseteq U$.
$\blacksquare$
