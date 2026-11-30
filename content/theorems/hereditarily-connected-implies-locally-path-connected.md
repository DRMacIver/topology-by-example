---
name: Hereditarily connected spaces are locally path connected
kind: implication
hypotheses: [hereditarily-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace
cross_ids:
  pi-base: [T000553, T000857, T000869, T000854]
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be hereditarily connected. We show that every nonempty open set $U \subseteq X$
is path connected; then every neighbourhood of a point contains an open, path
connected neighbourhood of it.

Let $x, y \in U$. Of any two points of a hereditarily connected space, one lies in
the closure of the other; say $x \in \overline{\{y\}}$ (otherwise exchange the
roles of $x$ and $y$). Then every open set containing $x$ contains $y$. Define
$\gamma : [0, 1] \to U$ by $\gamma(t) = y$ for $t < 1$ and $\gamma(1) = x$. If
$W \subseteq X$ is open, then $\gamma^{-1}(W)$ is $[0, 1]$ if $x \in W$ (since
then $y \in W$), $[0, 1)$ if $y \in W$ and $x \notin W$, and empty otherwise; each
is open in $[0, 1]$. So $\gamma$ is a path in $U$ from $y$ to $x$. $\blacksquare$
