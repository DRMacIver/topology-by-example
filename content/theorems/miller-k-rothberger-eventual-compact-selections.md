---
name: Eventual selections from compact covers in the Miller model
kind: general
concerns:
  properties: [k-rothberger, countable-strong-fan-tightness, reznichenko]
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.of_miller
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Let $X$ be [$k$-Rothberger](../properties/k-rothberger.md). For any
sequence $(\mathcal U_n)$ of $k$-covers there are finite
$\mathcal V_n\subseteq\mathcal U_n$ such that every compact subset
of $X$ lies in a member of $\mathcal V_n$ for all sufficiently large $n$.

## Proof

Give $\mathcal P(X)$ the topology in which every proper subset is
isolated and the basic neighbourhoods of $X$ are
$$
N_K=\{W\subseteq X: W\text{ is open and }K\subseteq W\},
$$
where $K$ ranges over the compact subsets of $X$. These form a base
since $N_K\cap N_L=N_{K\cup L}$. The space is $T_1$, since each
proper subset misses a point and singletons are compact.

This space has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).
Only the point $X$ needs checking. Suppose $X$ belongs to the closure of
each of a sequence of families of subsets. If $X$ itself belongs to one
family, choose it there and choose arbitrarily elsewhere. Otherwise
the open sets in each family form a $k$-cover. Select one from each
so that the selected sets form a $k$-cover. Their family meets every
$N_K$, so its closure contains $X$.

For each $n$, the open sets contained in a member of each
$\mathcal U_i$ for $i\le n$ form a $k$-cover, by finite intersection.
Select one such set $W_n$ for each $n$ so that their range is a
$k$-cover. Its closure contains $X$, which is outside the range.
By the [Reznichenko property](miller-strong-fan-tightness-implies-reznichenko.md)
of $\mathcal P(X)$, there are pairwise disjoint finite subfamilies
$B_j$ of this range such that every $N_K$ meets all but finitely
many $B_j$.

Choose $j(n)\ge n$ such that $B_{j(n)}$ contains none of
$W_0,\ldots,W_{n-1}$. For each set in $B_{j(n)}$ choose a member
of $\mathcal U_n$ containing it. These finitely many members form
$\mathcal V_n$. When $N_K$ meets $B_{j(n)}$, one of them
contains $K$, as required. $\blacksquare$
