---
name: A space with a point whose closure is the whole space is locally path connected
kind: general
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_forall_specializes
concerns:
  properties: [locally-path-connected]
---
## Statement

Let $X$ be a space with a point $p$ whose closure $\overline{\{p\}}$ is $X$. Then
$X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Since every point lies in the closure of $\{p\}$, every nonempty open set, and so
every neighbourhood of a point, contains $p$. We show that every neighbourhood $N$
of a point is path connected; then it is a path connected neighbourhood inside
itself. Let $z \in N$, and let $\gamma : [0, 1] \to X$ send every $t < 1$ to $p$
and $1$ to $z$. An open set containing $z$ also contains $p$, so the preimage of an
open set is $\emptyset$, $[0, 1)$ or $[0, 1]$, and $\gamma$ is continuous. Its
values lie in $\{p, z\} \subseteq N$. So every point of $N$ is joined to $p$ by a
path in $N$, and two points $y, z \in N$ are joined in $N$ by following the path
from $y$ to $p$ (the path from $p$ to $y$ run backwards) by the path from $p$ to
$z$. $\blacksquare$
