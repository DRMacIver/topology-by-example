---
name: 'Disjoint thinnings missed infinitely often by finite unions'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DominatingMad.thin
---
## Statement

Let $\mathcal F$ be a family of subsets of $X$ with
$|\mathcal F|<\mathfrak d$, where $\mathfrak d$ is the
[dominating number](bounding-dominating-splitting-numbers.md).
Suppose $S_n\subseteq X$ are infinite and each $B\in\mathcal F$
meets $S_n$ in a finite set for all but finitely many $n$.

There are pairwise disjoint infinite $T_n\subseteq S_n$ such that
every finite union of members of $\mathcal F$ misses infinitely
many $T_n$.

## Proof

Enumerate $\mathbb N^2$, choosing a fresh $u_{n,k}\in S_n$
at each step. For every finite $\mathcal C\subseteq\mathcal F$
and all sufficiently large $n$, there are only finitely many
$k$ with $u_{n,k}\in\bigcup\mathcal C$. Bound these $k$ by
$f_{\mathcal C}(n)$, using zero when no bound exists.

There are fewer than $\mathfrak d$ finite subfamilies. Choose $g$
such that $g(n)>f_{\mathcal C}(n)$ infinitely often for each
$\mathcal C$. The sets $T_n=\{u_{n,k}:k>g(n)\}$ work. $\blacksquare$

The [thinning theorem with distinct splitting codes](transversal-coded-thin.md)
uses this lemma on a different [small family of tests](transversal-coded-tests.md)
for each group of rows. Only the proper initial segments of the
splitting family need to have size less than $\mathfrak d$.
