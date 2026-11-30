---
name: Connected, locally path connected spaces are path connected
kind: implication
hypotheses: [connected, locally-path-connected]
conclusion: path-connected
cross_ids:
  pi-base: [T000095, T000861]
status: lean
lean: TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace
references:
  - {source: willard, locator: "27.5"}
---
## Statement

Every [connected](../properties/connected.md),
[locally path connected](../properties/locally-path-connected.md) space is
[path connected](../properties/path-connected.md).

## Proof

Let $X$ be connected and locally path connected. If $X$ is empty, it is path
connected. Otherwise fix $x_0 \in X$, and let $P$ be the set of points joined to
$x_0$ by a path. We show that $P$ is open and closed.

*$P$ is open.* Let $y \in P$, and let $M$ be a path connected neighbourhood of
$y$. Each $z \in M$ is joined to $y$ by a path, and a path from $x_0$ to $y$
followed by it is a path from $x_0$ to $z$. So $M \subseteq P$.

*$P$ is closed.* Let $y \notin P$, and let $M$ be a path connected neighbourhood
of $y$. If some $z \in M$ lay in $P$, a path from $x_0$ to $z$ followed by a path
from $z$ to $y$ would join $x_0$ to $y$. So $M \subseteq X \setminus P$.

The set $P$ contains $x_0$, so it is nonempty, and since $X$ is connected,
$P = X$. So every point is joined to $x_0$ by a path, and $X$ is path connected,
by the equivalent form of [path connectedness](../properties/path-connected.md)
for nonempty spaces. $\blacksquare$
