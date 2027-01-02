---
name: "Local lower bounds at a failure of the full transversal dichotomy"
kind: general
concerns:
  properties: [t2, pointwise-countable-type, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.local_bounds
---
## Statement

Write $X'$ for the [first derivative](../glossary/cantor-bendixson-derivative.md)
of $X$. The *pseudocharacter* $\psi(D)$ of a Hausdorff space $D$
is the least infinite cardinal $\kappa$ such that each singleton is
the intersection of at most $\kappa$ open subsets of $D$.

Suppose the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails at $x$ in a Hausdorff space $X$. Let $x\in K\subseteq X$,
where $K$ is compact and has a countable [outer base](compact-base-modulo-finite.md)
in $X$.
For every open neighbourhood $U$ of $x$, the subspace
$D=K\cap U\cap X'$ satisfies
$$
\psi(D)\ge\mathfrak b,\qquad |D|\ge\mathfrak b,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
Here the points of $D$ are nonisolated in the ambient space $X$.

## Proof

The point $x$ belongs to $X'$, since no infinite set can converge to
an isolated point. Thus $x\in D$. Suppose $\kappa=\psi(D)<\mathfrak b$.

*Closed neighbourhoods in $X$.* Choose at most $\kappa$ open
neighbourhoods of $x$ in $X$ whose traces on $D$ intersect in
$\{x\}$. Adjoin $U$ to the family. For each member $W$, the compact
set $K\setminus W$ and $x$ have disjoint open neighbourhoods by
Hausdorffness. The complement $F_W$ of the one containing
$K\setminus W$ is a closed neighbourhood of $x$ and satisfies
$K\cap F_W\subseteq W$. Consequently
$$
K\cap X'\cap\bigcap_W F_W\subseteq\{x\}.
$$
Indeed $F_U$ first restricts the intersection to $D$.

*Convergence at $x$.* The [compact set construction](compact-base-modulo-finite.md)
gives a neighbourhood base modulo finite sets at $x$ of size at most
$\kappa$. Hence [$\alpha_1$ holds at $x$](base-modulo-finite-alpha-1.md).
For disjoint rows this supplies one converging set containing all
but finitely many points of every row, contrary to failure of the
first alternative of the dichotomy.

Finally $\psi(D)\le\max(\aleph_0,|D|)$, since one can omit every
other point separately using the open complement of its singleton.
The [uncountability of $\mathfrak b$](bounding-dominating-splitting-numbers.md)
gives the second bound. $\blacksquare$
