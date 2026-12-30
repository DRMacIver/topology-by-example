---
name: Neighbourhood assignments at a point of a monotonically normal space
kind: general
concerns: {properties: [monotonically-normal]}
status: lean
lean: TopologyByExample.ColourGraph.local_assignment
---
## Statement

Fix $x$ in a [monotonically normal](../properties/monotonically-normal.md)
space $X$. There is an open neighbourhood assignment $y\mapsto F(y)$
such that for every open neighbourhood $U$ of $x$ the union
$$
\bigcup_{y\notin U}F(y)
$$
misses some open neighbourhood of $x$.

## Proof

Let $m(y,U)$ be neighbourhoods as in the definition of monotone
normality. The set $X\setminus\{x\}$ is open since $X$ is T₁. Put
$F(x)=X$ and $F(y)=m(y,X\setminus\{x\})$ for $y\ne x$. If $F(y)$ meets
$m(x,U)$ then $y\in U$. For $y\ne x$ this follows from the
defining condition, since $x\notin X\setminus\{x\}$. Thus $m(x,U)$ is
the required neighbourhood. $\blacksquare$
