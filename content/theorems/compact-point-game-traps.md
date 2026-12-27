---
name: 'Local trapping by compact-valued maps'
kind: general
concerns: {properties: [weakly-locally-compact, t2, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Strategy.Wins.bounds
---
## Statement

Suppose $X$ is [Hausdorff](../properties/t2.md), each point has a
[compact neighbourhood](../properties/weakly-locally-compact.md)
and K has a winning $k$-Markov strategy for some finite $k$ in
the [compact-point game](compact-point-game-blocks.md).

There are compact-valued maps $R_i$ on $X$, indexed by
$i\in\mathbb N$, satisfying the
[escape condition](compact-point-game-late.md) and the following
**trapping condition**. For every $x$ there are an index $i$
and an open neighbourhood $V$ of $x$ such that
$$
x\in R_i(y)\quad\text{for every }y\in V.
$$

## Proof

For compact $X$ use the constant value $X$ throughout. Otherwise
take the [block bounds](compact-point-game-blocks.md). They
already satisfy the escape condition.

Suppose trapping fails at $x$. In particular $x\notin K_0$ since
every bound contains $K_0$. Fix a compact neighbourhood $C$ of
$x$. Play in blocks, keeping $x\notin S(h)$ at each boundary $h$.
Take the index $i$ at $h$. Since $S(h)$ is compact and $X$ is
Hausdorff, $\operatorname{int}C\setminus S(h)$ is an open
neighbourhood of $x$. Choose $y$ there with $x\notin R_i(y)$.
The block beginning with $y$ can then be completed to a boundary
$l$ with $x\notin S(l)$. This legal play visits $C$ infinitely
often, a contradiction. $\blacksquare$
