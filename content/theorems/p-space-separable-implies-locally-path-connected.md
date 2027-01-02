---
name: "P-space, Separable implies Locally path connected"
kind: implication
hypotheses: [p-space, separable]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable
---
## Statement

Every [separable](../properties/separable.md) [P-space](../properties/p-space.md) is [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be a P-space with a countable dense set $D$.

*Every open set $G$ containing a point $x$ contains an open set $V \ni x$ such that
$x \in \overline{\{d\}}$ for every $d \in D \cap V$.* For each $d \in D$ with
$x \notin \overline{\{d\}}$, the set $X \setminus \overline{\{d\}}$ is an open neighbourhood of
$x$ missing $d$. Let $V$ be the intersection of $G$ with all these sets. There are countably
many of them, so $V$ is open.

Let $G$ be an open set containing $x$, and let $V \subseteq G$ be as above. We show that $V$ is
path connected, for which it is enough to join $x$ to each point $y \in V$ by a path in $V$.
Applying the same statement to $y$ and $V$ gives an open set $V'$ with $y \in V' \subseteq V$
such that $y \in \overline{\{d\}}$ for every $d \in D \cap V'$. Since $D$ is dense, there is a
point $d \in D \cap V'$. It lies in $V$, so $x \in \overline{\{d\}}$ and
$y \in \overline{\{d\}}$. Define
$$\gamma(0) = x, \qquad \gamma(t) = d \text{ for } 0 < t < 1, \qquad \gamma(1) = y.$$
Let $H$ be an open set. If $d \in H$, then $\gamma^{-1}(H)$ contains $(0,1)$, so it is open in
$[0,1]$. If $d \notin H$, then $H$ contains neither $x$ nor $y$, and $\gamma^{-1}(H)$ is empty.
So $\gamma$ is a path in $V$ from $x$ to $y$. $\blacksquare$
