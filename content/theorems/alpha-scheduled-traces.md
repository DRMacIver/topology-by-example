---
name: 'Allowed sets compute cofinite capture and infinite intersection on every array'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.Solution.row_iff
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$, allowing the full ideal. Fix a free P-point
ultrafilter $p$ and a family $\mathcal J$ of subsets of
$D=\mathbb N^2$ satisfying the
[three conditions on $K=\mathcal J^\perp$](alpha-scheduled-matrix.md)
for these ideals.

Give $D$ the following topology. All points other than $o=(0,0)$
are isolated. A set containing $o$ is open if and only if it
contains all but finitely many points of every $C\in K$.
This defines a topology since the condition passes to supersets
and finite intersections. A set $A\subseteq D$ *converges* to $o$
if every neighbourhood of $o$ misses only finitely many points
of $A$. In particular finite sets converge.

Take any [converging array](alpha-triple-tails.md) $s$ at $o$.
Fix one of the requirements
$$
 s_n\setminus A\ \text{is finite},\qquad
 s_n\cap A\ \text{is infinite}.
$$
For any $E\subseteq\mathbb N$, the corresponding
[row ideal](alpha-triple-tests.md) of $s$ contains $E$ if and
only if some [allowed set](alpha-scheduled-selections.md) $A$
satisfies the requirement for every $n\in E$.

## Proof

*Converging sets are allowed.* Every $C\in K$ converges to $o$
by definition of the open sets. Conversely, for $Z\in\mathcal J$,
the set $D\setminus(Z\setminus\{o\})$ is a neighbourhood of $o$,
since each $C\in K$ meets $Z$ finitely. A set converging to $o$
must therefore meet each $Z$ finitely, so belongs to $K$ and is
allowed. In particular any witness to membership in the row ideal
is allowed.

*Replacing an allowed set by a converging set.* Let $A$ be
allowed. The traces $s_n\cap A$ belong to $K$ by heredity,
and their union is allowed since it is contained in $A$. The
second condition on $K$ gives a single $C\in K$ with
$$
 (s_n\cap A)\setminus C\ \text{finite for every }n .
$$
This applies even to finite traces. If $s_n\setminus A$ is
finite, then $s_n\setminus C$ is contained in the union of
these two finite remainders. If $s_n\cap A$ is infinite, it
still has infinitely many points in $C$. Thus $C$ witnesses
membership for the same set $E$ of indices. $\blacksquare$

## The corner of the grid

This space is [countable](../properties/countable.md),
[Hausdorff](../properties/t2.md),
[almost discrete](../properties/almost-discrete.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md).
In fact the argument only needs $R_i=\{i\}\times\mathbb N\in K$
for every $i$.

The grid is countable. Each $R_i$ converges to $o$, so $o$ is
not isolated. The complement of each isolated singleton is open,
which separates any two distinct points since one is isolated.
Suppose $o\in\overline{A}\setminus A$. The complement of $A$
cannot be open, so $A\cap C$ is infinite for some $C\in K$.
Enumerating this intersection without repetitions gives a sequence
in $A$ converging to $o$. Constant sequences handle points of $A$,
and no isolated point outside $A$ lies in its closure.
$\blacksquare$
