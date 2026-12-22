---
name: Ultraconnected spaces are path connected
kind: implication
hypotheses: [ultraconnected]
conclusion: path-connected
status: lean
lean: TopologyByExample.UltraconnectedSpace.pathPreconnectedSpace
cross_ids:
  pi-base: [T000038]
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is
[path connected](../properties/path-connected.md).

## Proof

Let $X$ be ultraconnected, let $x, y \in X$, and choose
$z \in \overline{\{x\}} \cap \overline{\{y\}}$. Every open set containing $z$ meets
$\{x\}$ and $\{y\}$, so it contains both $x$ and $y$. Let $\gamma : [0, 1] \to X$
send every $t < 1/2$ to $x$, the point $1/2$ to $z$ and every $t > 1/2$ to $y$. We
show that $\gamma$ is continuous. Let $W \subseteq X$ be open. If $z \in W$, then
$x, y \in W$ and $\gamma^{-1}(W) = [0, 1]$. If $z \notin W$, then $\gamma^{-1}(W)$
is the union of $[0, 1/2)$, if $x \in W$, and $(1/2, 1]$, if $y \in W$, which is
open in $[0, 1]$. So $\gamma$ is a path from $x$ to $y$. $\blacksquare$
