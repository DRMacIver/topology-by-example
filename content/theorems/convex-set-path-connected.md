---
name: Two points of a convex set are joined by a path inside it
kind: general
status: lean
lean: TopologyByExample.joinedIn_of_convex
concerns:
  properties: [path-connected]
---
## Statement

Let $E$ be a real vector space with a topology in which addition
$E \times E \to E$ and scalar multiplication $\mathbb{R} \times E \to E$ are
continuous, let $s \subseteq t \subseteq E$ with $s$ convex, and let $x, y \in s$.
Then $x$ and $y$ are joined by a path with values in $t$.

## Proof

The map $\gamma(r) = (1 - r)x + ry$, for $r \in [0, 1]$, is continuous, since
addition and scalar multiplication are. Its values lie in $s$, by convexity, and so
in $t$, and $\gamma(0) = x$, $\gamma(1) = y$. $\blacksquare$
