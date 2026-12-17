---
name: Ultraconnected locally injectively path connected spaces are injectively path connected
kind: implication
hypotheses: [ultraconnected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_ultraconnected_locally
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md) space is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $X$ be an ultraconnected, locally injectively path connected space, and let $x, y \in X$ be
distinct points. Because $X$ is ultraconnected, there exists a point
$z \in \overline{\{x\}} \cap \overline{\{y\}}$. By local injective path connectedness, there is an
open injectively path connected set $V \subseteq X$ containing $z$. Since $z \in \overline{\{x\}}$
and $V$ is an open neighbourhood of $z$, we have $x \in V$; likewise $y \in V$. Since
$V$ is injectively path connected, there is an injective continuous map $\gamma : I \to V$ from $x$
to $y$, and composing with the inclusion $V \hookrightarrow X$ gives an injective
continuous map from $I$ to $X$ joining $x$ to $y$. $\blacksquare$
