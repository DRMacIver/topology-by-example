---
name: Connected linearly orderable spaces are locally connected
kind: implication
hypotheses: [linearly-orderable, connected]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_exists_linearOrder
cross_ids:
  pi-base: [T000522]
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) connected space is
[locally connected](../properties/locally-connected.md).

## Proof

Let $<$ be a linear order whose order topology is the topology of $X$, and suppose
that $X$ is connected. A set $C \subseteq X$ is *order-convex* if $a, b \in C$ and
$a \le s \le b$ imply $s \in C$.

*Claim 1: an order-convex set $C$ is not the union of two disjoint nonempty sets
open in $C$.* For $a \le b$ in $C$, the map $r \colon X \to X$,
$r(s) = \max(a, \min(s, b))$, is continuous, since $\min$ and $\max$ are
continuous in the order topology. Its image $r(X)$ contains $r(a) = a$ and
$r(b) = b$, lies in $[a, b] = \{s : a \le s \le b\} \subseteq C$, and is connected
as a continuous image of the connected space $X$. So any two points of $C$ lie in a
connected subset of $C$. If $C = A \cup A'$ with $A$ and $A'$ disjoint, nonempty
and open in $C$, choose $a \in A$ and $a' \in A'$ and a connected set
$K \subseteq C$ containing both; then $K \cap A$ and $K \cap A'$ are disjoint,
nonempty, open in $K$ and cover $K$, which is impossible.

*Claim 2: every neighbourhood $N$ of a point $x$ contains a connected
neighbourhood of $x$.* Let $C$ be the set of $y \in X$ such that the closed
interval between $x$ and $y$, $[\min(x, y), \max(x, y)]$, lies in $N$. Then
$x \in C \subseteq N$. The set $C$ is order-convex: if $a \le s \le b$ with
$a, b \in C$, the interval between $x$ and $s$ lies in the union of the intervals
between $x$ and $a$ and between $x$ and $b$. It is a neighbourhood of $x$: $N$
contains a basic open set $B \ni x$, which is an open interval, an open ray or $X$,
and for $y \in B$ the interval between $x$ and $y$ lies in $B$, so
$B \subseteq C$. By Claim 1, $C$ is connected.

Every neighbourhood of each point containing a connected neighbourhood of the
point is an equivalent form of
[local connectedness](../properties/locally-connected.md). $\blacksquare$
