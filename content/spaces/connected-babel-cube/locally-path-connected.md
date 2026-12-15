---
value: true
status: lean
lean: TopologyByExample.ConnectedBabelCube.locallyPathConnectedSpace
---
As shown on the [path-connectedness page](path-connected.md), each factor $X \in \mathcal{K}$ is
path connected. Each point $a$ of a finite space has a least open neighbourhood $U_a$, the
intersection of its finitely many open neighbourhoods, and $U_a$ is path connected: for $b \in U_a$
the map $\gamma : [0, 1] \to U_a$ with $\gamma(0) = a$ and $\gamma(t) = b$ for $t > 0$ is
continuous, since an open set containing $a$ contains $U_a$, so its preimage is $[0, 1]$, an open
set containing $b$ but not $a$ has preimage $(0, 1]$, and any other open set has empty preimage.
Let $x \in \mathcal{C}$ and let $W$ be a neighbourhood of $x$. It contains a basic open set
restricting the coordinates in a finite set $E \subseteq \mathcal{K}$; shrinking the restriction on
$X \in E$ to $U_{x_X}$ gives the neighbourhood
$$V = \prod_{X \in E} U_{x_X} \times \prod_{X \notin E} X \subseteq W$$
of $x$. Each factor of $V$ is path connected, so $V$ is path connected: paths in the factors combine
coordinatewise into a path in $V$. $\blacksquare$
