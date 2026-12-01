---
name: Dense subspaces inherit extremal disconnectedness
kind: general
status: lean
lean: TopologyByExample.extremallyDisconnected_of_isDenseInducing
---
## Statement

Every dense subspace of an extremally disconnected space is extremally disconnected.

## Proof

Let $X$ be dense in $Y$, and write an open set $U\subseteq X$ as $V\cap X$ for an open $V\subseteq Y$. Density gives $V\subseteq\overline{V\cap X}^{\,Y}$, and hence $\overline{U}^{\,Y}=\overline V^{\,Y}$. Therefore
$$
\overline U^{\,X}=X\cap\overline V^{\,Y}.
$$
If $Y$ is extremally disconnected, $\overline V^{\,Y}$ is open in $Y$, so $\overline U^{\,X}$ is open in $X$. $\blacksquare$
