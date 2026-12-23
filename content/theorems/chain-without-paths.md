---
name: Chains without nonconstant paths
kind: general
concerns:
  properties: [totally-path-disconnected]
status: lean
lean: TopologyByExample.JonesChain.totallyPathDisconnectedSpace
---
## Statement

Let $Z$ be a [totally path disconnected](../properties/totally-path-disconnected.md) $T_1$ space. Then every [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ is totally path disconnected.

## Proof

Let $\gamma\colon[0,1]\to C_A(Z)$ be a path. The space $C_A(Z)$ is $T_1$, since [the copies are closed](chain-closed-copies.md) and the apices are closed. So it suffices to find $t_0$ such that $\gamma^{-1}(\gamma(t_0))$ is open: this set is then clopen and nonempty, and so $\gamma$ is constant. We use the thick family $(z_{i,l})$, and we denote by $N$ the open set of all points of $Z$ outside this family.

*A value in some $\kappa_n(N)$.* Let $\gamma(t_0)\in\kappa_n(N)$. The set $\kappa_n(N)$ is open in $C_A(Z)$ and homeomorphic to $N$. If $\gamma(t)=\gamma(t_0)$, then $t$ has a neighbourhood in $[0,1]$ that is an interval and is mapped into $\kappa_n(N)$. As all paths in $N$ are constant, $\gamma$ is constant on this interval.

*No such value, but a value in a copy.* Let $\gamma(t_0)=x$ be a glued point, and suppose that $\gamma$ has no value in any set $\kappa_n(N)$. The set that consists of $x$ and all sets $\kappa_n(N)$ is a [neighbourhood](chain-neighbourhoods.md) of $x$, since all sets of points of the thick family are closed. So $\gamma$ has the value $x$ in a neighbourhood of every point $t$ with $\gamma(t)=x$.

*Only apices as values.* Then the image of $\gamma$ is a finite $T_1$ space, so every subset of it is open in it. Hence $\gamma^{-1}(\gamma(0))$ is open. $\blacksquare$
