---
name: Path connected linearly orderable spaces are locally path connected
kind: implication
hypotheses: [linearly-orderable, path-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder
cross_ids:
  pi-base: [T000523]
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md)
[path connected](../properties/path-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $<$ be a linear order whose order topology is the topology of $X$, and suppose
that any two points of $X$ are joined by a path. A set $C \subseteq X$ is
*order-convex* if $a, b \in C$ and $a \le s \le b$ imply $s \in C$.

*Claim 1: a nonempty order-convex set $C$ is path connected.* Let $a, b \in C$;
exchanging the roles of $a$ and $b$ if necessary, $a \le b$. The map
$r \colon X \to X$, $r(s) = \max(a, \min(s, b))$, is continuous, since $\min$ and
$\max$ are continuous in the order topology. It satisfies $r(a) = a$ and
$r(b) = b$, and its values lie in $[a, b] = \{s : a \le s \le b\}$, which is
contained in $C$. If $\gamma$ is a path in $X$ from $a$ to $b$, then
$r \circ \gamma$ is a path from $a$ to $b$ with values in $C$.

*Claim 2: the path connected neighbourhoods of a point $x$ form a neighbourhood
basis at $x$.* Let $N$ be a neighbourhood of $x$, and let $C$ be the set of
$y \in X$ such that the closed interval between $x$ and $y$,
$[\min(x, y), \max(x, y)]$, lies in $N$. Then $x \in C \subseteq N$. The set $C$
is order-convex: if $a \le s \le b$ with $a, b \in C$, the interval between $x$
and $s$ lies in the union of the intervals between $x$ and $a$ and between $x$
and $b$. It is a neighbourhood of $x$: $N$ contains a basic open set $B \ni x$,
which is an open interval, an open ray or $X$, and for $y \in B$ the interval
between $x$ and $y$ lies in $B$, so $B \subseteq C$. By Claim 1, $C$ is path
connected.

So $X$ is [locally path connected](../properties/locally-path-connected.md).
$\blacksquare$
