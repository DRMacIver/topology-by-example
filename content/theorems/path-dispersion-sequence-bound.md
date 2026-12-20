---
name: "The size of the union of nondegenerate path components"
kind: general
concerns:
  properties: [path-connected, unique-sequential-limits, totally-disconnected]
status: lean
lean: TopologyByExample.ArcSize.path_bound
---
## Statement

Let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md)
and let $D$ be a dispersion set in $X$, so that $X\setminus D$ is
totally disconnected. The union of all
nondegenerate path components has cardinality at most $|D|^{\aleph_0}$.

## Proof

[Singletons are closed](unique-sequential-limits-implies-t1.md) since
a constant sequence converges to every point of the closure of
its range. Join a point $x$ of the union
to a different point by a path $p$. If no sequence in $D$ converges
to $x$, the closed set $p^{-1}\{x\}$ misses the closure of
$p^{-1}(D)$ by first countability of the interval. Each point of
$p^{-1}\{x\}$ then has a connected neighbourhood whose image misses
$D$. The image must be $\{x\}$. Thus $p^{-1}\{x\}$ is also open,
contradicting connectedness of the interval.

Choose a sequence in $D$ converging to each point of the union.
Uniqueness of limits makes the choices distinct. $\blacksquare$
