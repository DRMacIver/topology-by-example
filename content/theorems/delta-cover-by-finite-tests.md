---
name: Covering a δ-space by sets satisfying finite tests
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.cover_of_finite_tests
concerns: {properties: [omega-lindelof]}
---
## Statement

A space $X$ has the *$\delta$ property* if, for each open
[$\omega$-cover](gamma-and-omega-covers.md) of $X$, every family of
subsets of $X$ containing the cover and closed under sequential lower
limits contains $X$. The lower limit of a sequence of sets consists
of the points belonging to all sufficiently late terms.

Let $X$ have the $\delta$ property. For each $n\in\mathbb N$ let
$P_n$ be a condition on subsets of $X$. Suppose that

* $P_n(\varnothing)$ holds for each $n$,
* $P_n(A)$ holds if and only if $P_n(F)$ holds for every finite
  $F\subseteq A$, and
* every finite subset of $X$ lies in some open set $U$ satisfying
  $P_n(U)$ for some $n$.

Then $X=\bigcup_n A_n$ for sets $A_n$ satisfying $P_n(A_n)$.

## Proof

If $P_n(X)$ holds, take $A_n=X$ and all other sets empty. Otherwise
the open sets satisfying at least one of the conditions form an
$\omega$-cover.

Consider the family of sets $S$ satisfying at least one of the following
two conditions.

1. Some $P_n(S)$ holds.
2. There are sets $B_{ij}$ for $i,j\in\mathbb N$ such that
   $S\subseteq\bigcup_i\liminf_j B_{ij}$ and each $B_{ij}$
   satisfies $P_n$ for some $n\ge j$.

This family is closed under lower limits. Indeed, let $S=\liminf_k S_k$
for a sequence from the family. If infinitely many terms satisfy (2),
their union contains $S$. List the rows of all their arrays together
to witness (2) for $S$. If some fixed $P_n$ holds for infinitely many
terms, each finite subset of $S$ lies in one of those terms and so
satisfies $P_n$. Thus $P_n(S)$ holds.

In the remaining case, for each $j$ all sufficiently late terms
satisfy (1) and fail every $P_n$ with $n<j$. Pick one such term
$S_{k_j}$ with $k_j\ge j$. Repeating the row $(S_{k_j})_j$ gives
(2) for $S$.

The $\delta$ property now gives (2) for $X$. Visit every row $i$
infinitely often. On each visit take a column $j$ exceeding all
previously used indices $n$ and assign $B_{ij}$ to $A_n$ for a
witnessing $n\ge j$. Fill unused positions with the empty set. Each
point belongs to all sufficiently late terms of at least one row,
so the assigned sets cover $X$. $\blacksquare$
