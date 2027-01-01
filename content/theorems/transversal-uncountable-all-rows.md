---
name: 'Cofinite capture on the grid with interleaved paths'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.Model.all_rows
---
## Statement

The [grid with interleaved paths](transversal-uncountable-grid.md) $X$
has [cofinite capture on every row](transversal-all-rows.md)
at each point $x$.

Explicitly, let $(R_r)_{r\in\mathbb N}$ be countably infinite sets
converging to $x$, possibly overlapping. Suppose that whenever each
$R_r$ is thinned to an infinite subset, some set converging to $x$
meets every thinned row. Then a single set converging to $x$
contains all but finitely many points of every $R_r$.

## Proof

An infinite set cannot converge to an isolated point, so take $x=o$.
As in the [argument for the grid with height bounds](transversal-path-full.md),
call $E\subseteq X$ *small* if $E\cap R_r$ is finite for every $r$.
We first obtain one small set at each exceptional path, then reduce
these requirements to a countable family.

*A common depth.* Fix an exceptional path $v$ and put
$$
 E_n=C(v,n)\setminus V_v.
$$
Every set converging to $o$ misses some $E_n$ by the
[convergence criterion](transversal-uncountable-grid.md). For each
$r$ let $n_r$ be least with $R_r\cap E_{n_r}$ finite. When
$n_r>0$, thin $R_r$ to the infinite set $R_r\cap E_{n_r-1}$.
Keep the other rows unchanged.

Take a set converging to $o$ that meets each thinned row. It misses
some $E_n$. If $n_r>n$, then the thinned row lies in $E_n$ because
these sets decrease. Thus $n_r\le n$ for every $r$, and $E_n$
is small.

*One small set per cone.* At a cone $U$ put
$$
 H_\xi(U)=\{(p,m)\in U:m>f_\xi(|p|)\}
 \qquad(\xi<\mathfrak b).
$$
If $U$ is small take $M(U)=U$. Otherwise take $M(U)=H_\eta(U)$
for the least $\eta$ with $H_\eta(U)$ small, if there is one.
In the remaining case take $M(U)=\varnothing$.

Whenever $H_\xi(U)$ is small, $M(U)$ contains every point of
$H_\xi(U)$ of sufficiently great word length. This holds immediately
if $M(U)=U$. Otherwise $\eta\le\xi$, so
$f_\eta(l)\le f_\xi(l)$ for all sufficiently large $l$ by the
[scale inequalities](bounding-scales.md).

*Capturing the rows.* Enumerate the cones by their finite defining
words. From $R_r$ delete $M(U)$ for the first $r$ cones and let $A$
be the union of the remainders. Each row loses only finitely many
points. For each $U$, only finitely many rows contribute to
$A\cap M(U)$ and each contributes finitely many points.

At the path $v$ take the common depth $n$ above and put $U=C(v,n)$.
If $V_v=\varnothing$, then $E_n=U$. If $v=w(z_\xi)$, then
$E_n=H_\xi(U)$. In both cases $M(U)$ contains every point of $E_n$
of sufficiently great word length. Take a deeper cone at $v$ past
that length bound and past all word lengths in $A\cap M(U)$.
It misses $A\cap E_n$, so $A$ satisfies the test at $v$.
This treats every exceptional path. At each $v\in S$ we have
$V_v=X$. Thus $A$ converges to $o$ and contains a cofinite subset
of every row. $\blacksquare$
