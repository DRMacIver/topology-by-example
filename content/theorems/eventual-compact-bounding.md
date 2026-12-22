---
name: 'Eventual compact selections below the bounding number'
kind: general
concerns:
  properties: [k-lindelof, k-menger, omega-choose-groupable]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.of_small_cofinality
---
## Statement

Let $X$ be [$k$-Lindelöf](../properties/k-lindelof.md) and suppose
there is a family $(K_i)_{i\in I}$ of compact subsets such that
every compact subset of $X$ lies in some $K_i$.
If $|I|$ is less than the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$,
then every sequence of $k$-covers admits finite selections such that
each compact set lies in one selected member in every sufficiently
late round.

## Proof

Take a countable $k$-subcover from each cover, listing its members
as $U_{n,j}$ for $j\in\mathbb N$ at round $n$, allowing repetitions.
For each $i,n$ take
$f_i(n)$ with $K_i\subseteq U_{n,f_i(n)}$. Since $|I|<\mathfrak b$,
some $g\in\mathbb N^{\mathbb N}$ eventually dominates every $f_i$.
Select $U_{n,j}$ for $j\le g(n)$. For any compact $K$ choose
$i$ with $K\subseteq K_i$. All sufficiently late selections include
$U_{n,f_i(n)}$, which contains $K$. $\blacksquare$
