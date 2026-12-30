---
name: 'A T₁ Gδ space with a finite-to-one open map to a space of countable spread has countable spread'
kind: general
concerns:
  properties: [gdelta-space, t1, countable-spread]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.spread
---
## Statement

Suppose $f:X\to Y$ is an open map, not necessarily continuous, and
every fibre $f^{-1}(y)$ is finite. Let $X$ be a
[T₁](../properties/t1.md) [$G_\delta$ space](../properties/gdelta-space.md).
If $Y$ has [countable spread](../properties/countable-spread.md),
so does $X$.

## Proof

Take a discrete subspace $D\subseteq X$. It is a
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md).
Indeed, for each $x\in D$ take an open $U_x$ meeting $D$ only
at $x$. The set $U_x\setminus\{x\}$ is open and misses $D$, so it misses
$\overline D$. Thus $D=\overline D\cap\bigcup_{x\in D}U_x$, the
intersection of a $G_\delta$ set and an open set.

Choose countably many open supersets $V_n$ of $D$ that
[recover its trace on each fibre](finite-to-one-gdelta-traces.md).
Let $S_n$ consist of the $y\in f[D]$ where $V_n$ and $D$ agree
on $f^{-1}(y)$. If $y=f(x)\in S_n$ with $x\in D$, then
$f[U_x\cap V_n]$ is an open neighbourhood of $y$ meeting $S_n$
only at $y$. Hence $S_n$ is discrete and countable. Their union
$f[D]$ is countable, so finite fibres give countability of $D$.
$\blacksquare$
