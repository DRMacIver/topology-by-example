---
name: Eventual coverage by single selections from $k$-covers
kind: general
concerns:
  properties: [t2, k1-space, strategically-k-menger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.eventual_single_of_hausdorff_kOne
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$k_1$-space](../properties/k1-space.md) that is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
For each sequence $(\mathcal U_n)$ of $k$-covers of $X$ there are
$U_n\in\mathcal U_n$ such that every compact subset of $X$ lies
in $U_n$ for all sufficiently large $n$.

## Proof

The space is [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md).
Thin each $\mathcal U_n$ to a countable $k$-cover. Apply the
[countable family of compact tests](k1-t2-countable-compact-tests.md)
to the union of the thinned covers, obtaining compact sets
$L_0,L_1,\ldots$.

From the $n$th thinned cover choose $U_n$ containing
$L_0\cup\cdots\cup L_n$. For any compact $K$ there is a $j$ such
that all members of the thinned covers containing $L_j$ also contain
$K$. Thus $K\subseteq U_n$ whenever $n\ge j$. $\blacksquare$
