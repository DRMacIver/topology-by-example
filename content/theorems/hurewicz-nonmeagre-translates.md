---
name: Countably many translates of a nonmeagre Hurewicz subset
kind: general
concerns:
  properties: [hurewicz, separable, locally-compact, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.LuzinBoolean.hurewicz_translates
---
## Statement

Let $K$ be a [separable](../properties/separable.md)
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md).
If $S\subseteq K$ is [Hurewicz](../properties/hurewicz.md) and is
nonmeagre in $K$, then $K$ is the union of countably many right
translates of $S$.

## Proof

The set $S$ meets every countable dense set $D$ in $K$. Otherwise
$S\subseteq K\setminus D$, a $G_\delta$ set. The
[Hurewicz hull theorem](hurewicz-g-delta-hulls.md) gives a
$\sigma$-compact set $F$ between them. Every compact subset of $F$
is closed and misses the dense set $D$, hence is nowhere dense.
This makes $F$ and $S$ meagre, a contradiction.

In additive notation choose a dense sequence $(d_n)$. For every
$x\in K$, the sequence $(x+d_n)$ is dense, so $x+d_n\in S$ for
some $n$. Hence $K=\bigcup_n(S-d_n)$. $\blacksquare$
