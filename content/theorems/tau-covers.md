---
name: τ-covers lie between γ-covers and ω-covers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.tauCovers_subset_omegaCovers
references:
  - source: spm-bulletin-04
    locator: '§4, pp. 3–4'
    note: 'The membership condition for τ-covers and the inclusions for countable open covers.'
---
## Statement

For an open [cover](gamma-and-omega-covers.md) $\mathcal U$ of $X$ by
proper subsets, put $\mathcal U_x=\{U\in\mathcal U:x\in U\}$. Call
$\mathcal U$ a *$\tau$-cover* if every $\mathcal U_x$ is infinite
and, for every $x,y\in X$, at least one of
$\mathcal U_x\setminus\mathcal U_y$ and
$\mathcal U_y\setminus\mathcal U_x$ is finite.

Every $\tau$-cover is an $\omega$-cover.

## Proof

Let $\mathcal U$ be a $\tau$-cover. We show that every finite
subset of $X$ lies in infinitely many members. If $F$ is a
nonempty finite subset of $X$, choose $x\in F$ such that
$\mathcal U_x\setminus\mathcal U_y$ is finite for every $y\in F$.
This is possible by successive comparisons, since almost inclusion
is transitive. Delete the finitely many exceptions for each $y$ from
$\mathcal U_x$. Infinitely many members remain, all containing $F$.
The empty set is contained in every member, and the family is infinite
since a nonempty cover by proper subsets requires $X$ to be nonempty.
$\blacksquare$

Every open $\gamma$-cover is itself a $\tau$-cover, since every
$\mathcal U_x$ is cofinite in the infinite family $\mathcal U$.
Thus $\Gamma\subseteq\mathrm T\subseteq\Omega$.
