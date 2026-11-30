---
name: A T₁ space that is totally disconnected after removing one point is totally path disconnected
kind: general
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
concerns:
  properties: [totally-path-disconnected, totally-disconnected, t1]
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space and $p$ a point of $X$ such that every connected
subset of $X \setminus \{p\}$ has at most one point (the empty set counts as connected). Then $X$
is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

We show first that a path $\gamma \colon [0, 1] \to X$ is constant whenever some value
$q = \gamma(t_0)$ differs from $p$. Let $S = \gamma^{-1}(q)$. It is closed in $[0, 1]$, since
$\{q\}$ is closed in the T₁ space $X$. It is open: let $t \in S$. The set
$O = \gamma^{-1}(X \setminus \{p\})$ is open in $[0, 1]$, since $\{p\}$ is closed, and contains
$t$, since $\gamma(t) = q \ne p$. So some interval $J = (t - \varepsilon, t + \varepsilon) \cap [0, 1]$
lies in $O$. The interval $J$ is connected, so $\gamma(J)$ is a connected subset of
$X \setminus \{p\}$ containing $q$, and by hypothesis $\gamma(J) = \{q\}$, that is, $J \subseteq S$.
Since $[0, 1]$ is connected and $S$ is nonempty, open and closed, $S = [0, 1]$.

Now let $\gamma$ be a path from $x$ to $y$. If $x \ne p$, the path is constant by the first part,
applied with $t_0 = 0$, so $x = y$. If $y \ne p$, likewise with $t_0 = 1$. Otherwise $x = p = y$.
So any two points joined by a path are equal. $\blacksquare$
