---
name: Totally path disconnected spaces are T₁
kind: implication
hypotheses: [totally-path-disconnected]
conclusion: t1
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.t1Space
cross_ids:
  pi-base: [T000049]
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md) space
is [T₁](../properties/t1.md).

## Proof

Let $X$ be totally path disconnected, let $x \in X$ and let
$y \in \overline{\{x\}}$; we show that $y = x$, so that $\{x\}$ is closed. Define
$\gamma : [0, 1] \to X$ by $\gamma(t) = x$ for $t < 1$ and $\gamma(1) = y$. It is
continuous: let $W \subseteq X$ be open. If $y \in W$, then $W$ meets $\{x\}$, since
$y \in \overline{\{x\}}$, so $x \in W$ and $\gamma^{-1}(W) = [0, 1]$. If
$y \notin W$, then $\gamma^{-1}(W)$ is $[0, 1)$ or $\emptyset$, according as
$x \in W$ or not. In each case $\gamma^{-1}(W)$ is open in $[0, 1]$. So $\gamma$ is
a path from $x$ to $y$, and $x = y$. $\blacksquare$
