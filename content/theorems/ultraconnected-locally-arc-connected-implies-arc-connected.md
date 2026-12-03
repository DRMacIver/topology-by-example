---
name: Ultraconnected locally arc connected spaces are arc connected
kind: implication
hypotheses: [ultraconnected, locally-arc-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.arcConnectedSpace_of_ultraconnected_locallyArcConnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md),
[locally arc connected](../properties/locally-arc-connected.md) space is
[arc connected](../properties/arc-connected.md).

## Proof

Let $X$ be an ultraconnected, locally arc connected space, and let $x, y \in X$ be
distinct points. Because $X$ is ultraconnected, there exists a point
$z \in \overline{\{x\}} \cap \overline{\{y\}}$. By local arc connectedness, there is an
open arc-connected set $V \subseteq X$ containing $z$. Since $z \in \overline{\{x\}}$
and $V$ is an open neighbourhood of $z$, we have $x \in V$; likewise $y \in V$. Since
$V$ is arc connected, there is an injective continuous map $\gamma : I \to V$ from $x$
to $y$, and composing with the inclusion $V \hookrightarrow X$ gives an injective
continuous map from $I$ to $X$ joining $x$ to $y$. $\blacksquare$
