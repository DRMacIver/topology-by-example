---
name: A space with a point whose closure is the whole space is path connected
kind: general
status: lean
lean: TopologyByExample.pathPreconnectedSpace_of_forall_specializes
concerns:
  properties: [path-connected]
---
## Statement

Let $X$ be a space with a point $p$ whose closure $\overline{\{p\}}$ is $X$. Then
$X$ is [path connected](../properties/path-connected.md).

## Proof

Since every point lies in the closure of $\{p\}$, every nonempty open set contains
$p$. Let $x \in X$, and let $\gamma : [0, 1] \to X$ send every $t < 1$ to $p$ and
$1$ to $x$. An open set containing $x$ also contains $p$, so the preimage of an open
set is $\emptyset$, $[0, 1)$ or $[0, 1]$, all open, and $\gamma$ is a path from $p$
to $x$. So $p$ is joined to every point of the nonempty space $X$, which is
therefore path connected, by the equivalent form of
[path connectedness](../properties/path-connected.md) for nonempty spaces.
$\blacksquare$
