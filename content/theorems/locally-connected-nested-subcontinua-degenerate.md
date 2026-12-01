---
name: Local connectedness and nested subcontinua
kind: general
status: lean
lean: TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
concerns:
  properties: [locally-connected, compact, connected, t2]
---
## Statement

Let $X$ be a compact connected Hausdorff space in which any two intersecting
subcontinua are nested. If $X$ is locally connected, it has at most one point.

## Proof

Suppose $x\ne y$. Regularity and local connectedness give a connected open
neighbourhood $V$ of $x$ whose closure $C$ misses $y$. The compact connected
set $C$ is proper and nonempty, so its frontier is nonempty. Choose a
frontier point $z$. Since $x\in V\subseteq\operatorname{int}C$, $z\ne x$.

Choose a connected open neighbourhood $W$ of $z$ whose closure $D$ misses
$x$. The continua $C,D$ meet at $z$. They cannot satisfy $C\subseteq D$,
since $x\in C\setminus D$. They cannot satisfy $D\subseteq C$, since that
would make $W$ a neighbourhood of the frontier point $z$ contained in $C$.
This contradicts nesting. $\blacksquare$
