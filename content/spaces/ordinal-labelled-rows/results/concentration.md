---
name: 'A positive stage for infinitely many blocks'
status: lean
lean: TopologyByExample.Alpha.NoethTower.concentrate
---
## Statement

Suppose $S\subseteq D$ meets infinitely many indexed blocks
$F(p,A)$ in infinite sets. Then $S$ is
[positive](shells.md) at a stage $q$ where every point common to
the given blocks belongs to $P_q$.

## Proof

If infinitely many of the indices have the same stage $q$, use it.
The corresponding traces $T(q,A)$ differ from the blocks by finite
sets, so $S$ has positive support there. Every point of any of those
blocks is permitted at $q$.

Otherwise the stages form an infinite set $Q$. Each is an
accumulation point of $g[S]$ by the
[convergence of the blocks](../noetherian.md).
Choose an accumulation point $q=(\delta,u)$ of $Q$, using a
convergent subsequence as in the [infinite trace argument](maximal.md).
The [shell argument](shells.md) gives positivity at $q$.

If a common point $x$ has ordinal coordinate above $\delta+1$, then
at every stage of $Q$ with ordinal coordinate at most $\delta$, its
membership in the block requires the Cantor coordinates to equal
$j(x)$. Since $[0,\delta]$ is open and $K$ is Hausdorff, this forces
$u=j(x)$. Hence $x$ is permitted at $q$ in this case as well.
$\blacksquare$
