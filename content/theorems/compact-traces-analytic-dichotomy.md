---
name: 'σ-compactness from analytic compact traces and the $P$-ideal dichotomy'
kind: general
concerns:
  properties: [k1-space, k-menger, sigma-compact]
status: lean
lean: TopologyByExample.CoverGames.sigmaCompact_of_dichotomy
---
## Statement

Let $X$ be [compactly coherent](../properties/k1-space.md) and
[$k$-Menger](../properties/k-menger.md). Assume the
[$P$-ideal dichotomy on the underlying set of $X$](compact-finite-p-ideal-dichotomy.md).
For a sequence $f\colon\mathbb N\to X$ let
$$
J_f=\{s\subseteq\mathbb N:f[s]\text{ lies in a compact subset of }X\}.
$$
If for every $f$ the family $J_f$ is
[analytic](compact-traces-analytic.md) in $2^{\mathbb N}$, then
$X$ is [σ-compact](../properties/sigma-compact.md).

## Proof

*Countable families of compact bounds.* The space $X$ is
[$k$-Lindelöf](k-menger-implies-k-lindelof.md) and hence
[Lindelöf](k-lindelof-implies-lindelof.md). For every countable
$Y\subseteq X$ we claim there are compact sets $K_m$ such that
$Y\cap K$ lies in some $K_m$ for every compact $K$.

If $Y$ is empty take all $K_m$ empty. Otherwise list $Y$ by a
sequence $f$, allowing repetitions. By the
[analytic compact trace criterion](compact-traces-analytic.md)
there is a sequence $(s_m)$ in $J_f$ such that every member of $J_f$
lies in some $s_m$. Choose compact $K_m$ containing $f[s_m]$.
For each compact $K$ the set $f^{-1}[K]$ belongs to $J_f$, so
$Y\cap K=f[f^{-1}[K]]$ lies in some $K_m$.

*Relative compactness.* Since the
[bounding number is uncountable](bounding-number-bounds.md), the
[small trace criterion](compact-finite-p-ideal-small-traces.md)
makes the compact-finite sets a $P$-ideal. The
[dichotomy for compact-finite sets](compact-finite-p-ideal-dichotomy.md)
now gives a countable cover of $X$ by sets $B$ such that every
open cover of $X$ has a finite subfamily covering $B$.

*Compact bounds for the covering sets.* Fix one such $B$. Suppose
it lies in no compact set. The open sets missing at least one point
of $B$ form a $k$-cover. Indeed, the intersection of all open
supersets of a compact set is compact, since any finite union of
open sets covering that set covers the intersection too. Thus some
open superset misses a point of $B$.

Take a countable $k$-subcover $(U_n)$, with repetitions if necessary,
and choose $x_n\in B\setminus U_n$. The set $Y=\{x_n:n\in\mathbb N\}$
lies in no compact set, since such a compact set would lie in some
$U_n$ and hence miss $x_n$. Take $K_m$ as in the first step for this $Y$.
Choose $y_n\in Y\setminus\bigcup_{m\le n}K_m$, possible since a finite
union of compact sets is compact. Every compact set meets $Y$ only
inside some $K_m$, so it contains only finitely many terms $y_n$.
In particular the range is infinite.

By the [local finiteness argument](compact-finite-p-ideal-dichotomy.md)
every point of $X$ has an open neighbourhood meeting this range in a
finite set. No finite family of these neighbourhoods covers $B$, a
contradiction. Each covering set therefore lies in a compact set, and
the resulting countable family of compact sets covers $X$. $\blacksquare$
