---
value: true
status: lean
lean: TopologyByExample.ConnectedBabelCube.locallyArcConnectedSpace
---
Let $x \in \mathcal{C}$ and let $U$ be an open set containing $x$. It contains a basic open set
$V = \{y : y_X \in V_X \text{ for } X \in E\}$ containing $x$, with $E$ finite and each $V_X$
open; replacing $V_X$ by the smallest open neighbourhood $N$ of $x_X$ we may take each $V_X$ path
connected: for $y \in N$ every open set containing $x_X$ contains $y$, so the map sending
$[0, 1)$ to $y$ and $1$ to $x_X$ is a path in $N$. Then $V$ is homeomorphic to
$\prod_{X \in E} V_X \times \prod_{X \notin E} X$, a product of path connected spaces among whose
factors are all the indiscrete factors of $\mathcal{C}$ outside $E$. There are infinitely many
of these with at least two points, one of each size, so their product has at least
$\mathfrak{c}$ points. The
argument showing that [$\mathcal{C}$ is arc connected](arc-connected.md) uses only these two facts,
so $V$ is an open arc connected set with $x \in V \subseteq U$. $\blacksquare$
