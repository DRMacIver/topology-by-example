---
name: Closed points and homotopy in countably metacompact pseudonormal T₀ spaces of countable dimension
kind: general
concerns:
  properties: [t0, countably-metacompact, pseudonormal, countable-dimensional]
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_model
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [countable dimension](../properties/countable-dimensional.md).
The subspace $Y$ of closed points is Hausdorff and homotopy equivalent to $X$.
If $X$ has [covering dimension at most one](../properties/dim-at-most-one.md),
then so does $Y$.

## Proof

Every point $z\in X$ [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
Let $r(z)$ be a closed point in $\overline{\{z\}}$. This choice fixes
every closed point. Given a closed point $p$ and an open neighbourhood
$U$ of $p$, separate $\{p\}$ from the complement of $U$ by disjoint open
sets. This gives an open neighbourhood $V$ of $p$ with
$\overline V\subseteq U$. In particular distinct closed points have
disjoint neighbourhoods. If $r(z)=p$ then $z\in V$, and every point of
$V$ maps into $\overline V$. Thus $r$ is continuous.

The inclusion of $Y$ is a homotopy inverse to $r$. Keep $z$ fixed
until time $1$, then move it to $r(z)$. This is continuous at the
last instant since $r^{-1}(U\cap Y)$ is open and contained in $U$ for
each open subset $U$ of $X$.

As a [retract](retract-covering-dimension.md), $Y$ inherits the covering
dimension bound. $\blacksquare$
