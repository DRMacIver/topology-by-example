---
name: Selecting from countable γ-covers below the dominating number
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.sOne_countable_gamma_omega_of_cardinal_lt_dominatingNumber
---
## Statement

Let $X$ be a set of cardinality less than the
[dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$. From each member of a sequence of countable
[$\gamma$-covers](gamma-and-omega-covers.md) of $X$ one can select
a single set so that the selected family is an $\omega$-cover.

In particular this holds for countable Borel $\gamma$-covers in any
topology on $X$.

## Proof

Enumerate each cover without repetitions as
$\{U_{n,k}:k\in\mathbb N\}$. For every finite $F\subseteq X$ define
$f_F(n)$ to be the least $k$ for which $F\subseteq U_{n,j}$ whenever
$j\ge k$. Such a $k$ exists since each point belongs to all but
finitely many members of the cover.

There are fewer than $\mathfrak d$ finite subsets of $X$, so
some $g\in\mathbb N^{\mathbb N}$ escapes eventual domination by
every $f_F$. Thus $F\subseteq U_{n,g(n)}$ for infinitely many $n$.
Each selected set is proper, and the selected family is an
$\omega$-cover. $\blacksquare$
