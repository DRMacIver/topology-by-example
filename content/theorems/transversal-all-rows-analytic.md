---
name: 'Analytic tests on countable sets for cofinite capture on every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite]
  spaces: [cantor-set, baire-space]
status: lean
lean: TopologyByExample.Alpha.allRowsAt_of_analytic_supports
---
## Statement

Fix $x\in X$. For every injection $f:\mathbb N\to X$ with
$x\in f[\mathbb N]$, suppose at least one of the following families
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md) $2^{\mathbb N}$.
$$
\begin{aligned}
 &\{I\subseteq\mathbb N\mid f[I]\text{ converges to }x\},\\
 &\{I\subseteq\mathbb N\mid f[I]\text{ is disjoint from some neighbourhood of }x\}.
\end{aligned}
$$
We identify $I$ with its characteristic function. A set converges
to $x$ if every neighbourhood of $x$ contains all but finitely many
points of the set. The choice of family may depend on $f$.

Then [cofinite capture on every row](transversal-all-rows.md) holds
at $x$.

## Proof

Take pairwise disjoint countably infinite rows $S_n$ converging
to $x$. Suppose every thinning admits a set converging to $x$
that meets every thinned row. Choosing one point from each such
intersection gives a full transversal converging to $x$.

The set $D=\{x\}\cup\bigcup_n S_n$ is countably infinite, since it
is countable and contains $S_0$. Enumerate it without repetition by
$f:\mathbb N\to X$. For this $f$ one of the two families is analytic.
As every row lies in $f[\mathbb N]$, the
[analytic criterion for these rows](transversal-analytic-rows.md)
gives one set converging to $x$ that contains all but finitely many
points of every $S_n$. The [disjoint row test](transversal-all-rows.md)
now gives the conclusion. $\blacksquare$

## Sequences and open sets

One can check the first family using sequences. If for each such $f$
the set
$$
 \{u\in\mathbb N^{\mathbb N}\mid f(u(n))\to x\}
$$
is analytic in [Baire space](../spaces/baire-space/index.md), then
the first family is analytic by the
[equivalence for convergence of sets and of sequences](alpha-convergence-definability.md).

For the second family it suffices that
$\{f^{-1}(U)\mid U\text{ open in }X\}$ be analytic for each such $f$.
The [projection argument for open sets](transversal-analytic-open-codes.md)
applies since $x$ lies in the range of $f$.

On a countable space, one can also use
[a single enumeration with repetitions](transversal-all-rows-enumeration.md).
