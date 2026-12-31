---
name: 'Countably many neighbourhoods suffice on specialization chains of completely normal spaces'
kind: general
concerns:
  properties: [completely-normal, countable-tightness, t-d, countable-dimensional, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.NormalLimits.chain_basis
---
## Statement

Suppose $X$ is [completely normal](../properties/completely-normal.md).
Call a point of $\overline{\{x\}}$ *generic* there if it is topologically
indistinguishable from $x$, that is, if its closure is $\overline{\{x\}}$.
For each $x$, suppose that the generic points of $\overline{\{x\}}$ form
a relative $G_\delta$.
Then for each $x$ there are open neighbourhoods $V_n$ of $x$ such
that every neighbourhood of $x$ in $\overline{\{x\}}$ contains
some $V_n\cap\overline{\{x\}}$.

## Proof

*The chain.* Write $y\le z$ when $y\in\overline{\{z\}}$, so open sets
are upward closed. Incomparable points have disjoint open neighbourhoods
by complete normality applied to their singletons. Points below $x$
therefore form a chain, since any neighbourhoods of two such points
meet at $x$.

*Relative bases.* Put $A=\{y:y\le x,\ x\not\le y\}$. If
$x\notin\overline A$, take all $V_n=X\setminus\overline A$.
Otherwise choose open $V_n$ through $x$ whose intersection misses $A$.
For any open $U$ containing $x$, take $y\in U\cap A$ and $n$ with
$y\notin V_n$. Every point of $V_n$ below $x$ must be above $y$,
by comparability. Thus $V_n\cap\overline{\{x\}}\subseteq U$.
$\blacksquare$

## When the hypothesis holds

The relative $G_\delta$ hypothesis holds in a completely normal space
under any one of
[countable tightness](../properties/countable-tightness.md),
[$T_D$](../properties/t-d.md),
[countable dimension](../properties/countable-dimensional.md) or
[the existence of a countable dispersion set](../properties/has-countable-dispersion-set.md).

Suppose first that $X$ has countable tightness, and let $A$ be as in
the proof. If $x\notin\overline A$, the generic points are exactly the
points of $\overline{\{x\}}\setminus\overline A$. Otherwise take countable $B\subseteq A$ with $x\in\overline B$. For each
$b\in B$ take $V_b=X\setminus\overline{\{b\}}$. Given $y\in A$,
some neighbourhood of $x$ misses $y$ and meets $B$ at a point $b$.
Then $y\le b$, so $y\notin V_b$.

Under $T_D$ the singleton is relatively open in its closure.
For the remaining two assumptions use the
[countable layer argument](generic-points-countable-layers.md).
