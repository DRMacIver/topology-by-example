---
name: Finite selections from countable covers below the dominating number
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.sFinite_countable_of_cardinal_lt_dominatingNumber
---
## Statement

Let $|X|<\mathfrak d$, where $\mathfrak d$ is the
[dominating number](bounding-dominating-splitting-numbers.md).
From each member of a sequence of nonempty countable
covers of $X$ by proper subsets one can select a finite subfamily so that all the selected
sets together cover $X$.

## Proof

List each cover as $(U_{n,k})_{k\in\mathbb N}$, allowing repetitions.
For $x\in X$ let $f_x(n)$ be the least $k$ with $x\in U_{n,k}$. Choose
$g\in\mathbb N^{\mathbb N}$ which is not eventually dominated by
any $f_x$. The sets $U_{n,k}$ for $k\le g(n)$ cover $x$ whenever
$g(n)\ge f_x(n)$, hence for infinitely many $n$. $\blacksquare$

In particular, when $\mathfrak d>\aleph_1$, every set of $\aleph_1$
reals satisfies both this finite selection property for countable
Borel covers and the
[single selection property for countable Borel $\gamma$-covers](countable-gamma-covers-below-d.md)
with $\omega$-cover target. Neither property then forces a set of
reals to be countable.
