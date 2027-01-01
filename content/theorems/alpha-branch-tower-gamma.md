---
name: 'Single $\gamma$-selection on a generalised tower with the finite sets'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.sOne_gamma_gamma
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
In [Cantor space](../spaces/cantor-set/index.md) identify subsets
of $\mathbb N$ with their characteristic functions. Put
$L=\mathrm{Fin}\cup\{x[\mathbb N]:x\in X\}$, where
$\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

The subspace $L$ satisfies [$S_1(\Gamma,\Gamma)$](selection-principles.md).
From each of a sequence of open
[$\gamma$-covers](gamma-and-omega-covers.md) of $L$ one can
choose a member so that the family of chosen sets is a
$\gamma$-cover of $L$.

## Proof

From the $n$th cover take a sequence of distinct members
$V_{n,i}$, possible since a $\gamma$-cover is infinite.
Write $V_{n,i}=L\cap U_{n,i}$ with $U_{n,i}$ open in Cantor space.
For each $z\in L$ and each $n$, only finitely many indices $i$
have $z\notin U_{n,i}$, by distinctness.

By [indexed selection](alpha-branch-tower-indexed.md) there is
$p$ such that each $z\in L$ belongs to $V_{n,p(n)}$ for all
sufficiently large $n$. The chosen family is infinite. Otherwise
one of its members would recur infinitely often, and a point
outside that proper subset of $L$ would be missed infinitely
often. Hence the chosen family is a $\gamma$-cover. $\blacksquare$
