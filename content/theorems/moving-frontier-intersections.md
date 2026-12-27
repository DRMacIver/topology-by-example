---
name: 'Persistence of intersections with a moving boundary'
kind: general
concerns: {properties: [locally-connected]}
status: lean
lean: TopologyByExample.isOpen_setOf_frontier_inter_nonempty
---
## Statement

Let $K_x\subseteq Y$ vary over a space $X$, where $Y$ is locally
connected. Suppose $\{x:y\in K_x\}$ is closed for every $y\in Y$.
Suppose too that whenever an open set $V$ meets $\partial K_x$,
it meets $K_b$ for all $b$ sufficiently close to $x$.
Then for every open $U$ the parameters with $U\cap\partial K_x\ne\varnothing$
form an open set.

## Proof

Inside $U$ choose a connected open neighbourhood $V$ of a point
of $\partial K_x$. There is a point $w\in V\setminus K_x$.
By closedness of the parameter section at $w$, we still have $w\notin K_b$
for all nearby $b$. After shrinking the parameter neighbourhood we also
have $V\cap K_b\ne\varnothing$. A connected set meeting a set and its
complement meets its boundary, since the two interiors separate
the complement of the boundary. Thus $V$ meets $\partial K_b$. $\blacksquare$
