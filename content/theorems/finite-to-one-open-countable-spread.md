---
name: 'Lifting countable spread through finite-to-one open maps'
kind: general
concerns:
  properties: [gdelta-space, t1, countable-spread]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.spread
---
## Statement

Suppose $f:X\to Y$ is open with finite fibres and $X$ is a
[T₁](../properties/t1.md) [$G_\delta$ space](../properties/gdelta-space.md).
If $Y$ has [countable spread](../properties/countable-spread.md),
so does $X$.

## Proof

Take a discrete set $D\subseteq X$. It is locally closed.
Indeed, for each $x\in D$ take an open $U_x$ meeting $D$ only
at $x$. The open set $U_x\setminus\{x\}$ misses $\overline D$.
Thus $D=\overline D\cap\bigcup_{x\in D}U_x$ is $G_\delta$.

Choose countably many open supersets $V_n$ of $D$ that
[recover its trace on each fibre](finite-to-one-gdelta-traces.md).
Let $S_n$ consist of the $y\in f[D]$ where $V_n$ and $D$ agree
on $f^{-1}(y)$. If $y=f(x)\in S_n$ with $x\in D$, then
$f[U_x\cap V_n]$ is an open neighbourhood of $y$ meeting $S_n$
only at $y$. Hence $S_n$ is discrete and countable. Their union
$f[D]$ is countable, so finite fibres give countability of $D$.
$\blacksquare$
