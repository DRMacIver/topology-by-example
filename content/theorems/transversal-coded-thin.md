---
name: 'Thinning rows in an almost-disjoint family with distinct codes'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.Different.thin
---
## Statement

Let $\mathcal M$ be an almost-disjoint family of infinite subsets
of $\mathbb N$ with [distinct splitting codes](transversal-coded-mad.md)
for a well-ordered family of simultaneous splitters in which every
proper initial segment has size less than the
[dominating number](bounding-dominating-splitting-numbers.md).

Given distinct $B_n\in\mathcal M$ and infinite $R_n\subseteq B_n$,
there are infinite $T_n\subseteq R_n$ such that each finite union
of members of $\mathcal M$ misses infinitely many $T_n$ entirely.

## Proof

Use the [incompatible decisions lemma](transversal-coded-rows.md)
to get an injection $e$, subrows $Z_{k,m}\subseteq R_{e(k,m)}$
and pairwise incompatible sequences $\tau_k$. For each fixed $k$
the [avoidance lemma](transversal-coded-tests.md) gives infinite
$T_{e(k,m)}\subseteq Z_{k,m}$ such that every finite union of
members failing to match $\tau_k$ misses infinitely many of these
sets. The indices are all distinct, so these choices can be
combined. Keep $T_n=R_n$ off the range of $e$.

A member of $\mathcal M$ matches at most one $\tau_k$. Otherwise
it would be almost contained in both sides of one split despite
being infinite. Given a finite subfamily, choose $k$ such that none
of its members matches $\tau_k$. The sets from this group give
infinitely many indices as required. $\blacksquare$
