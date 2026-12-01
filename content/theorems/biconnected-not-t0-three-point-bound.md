---
name: Biconnected spaces that are not T₀ have at most three points
kind: general
status: lean
lean: TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
concerns:
  properties: [biconnected, t0, finite]
references:
  - {source: clontz-biconnected-t0, locator: "answer of 25 November 2023"}
---
## Statement

A [biconnected](../properties/biconnected.md) space that is not
[T₀](../properties/t0.md) has at most three points.

## Proof

Suppose $X$ has at least four points and distinct $a,b$ belong to exactly the
same open sets. Their pair is connected. Its complement is totally disconnected,
by [biconnectedness](disjoint-connected-subsets-of-biconnected.md).

The pair is closed. The points $a,b$ belong to the same closed sets, so
$\overline{\{a,b\}}=\overline{\{a\}}$. If $c$ lies in this closure outside
the pair, then $\{a,c\}$ is [connected](preconnected-between-closure.md). The component of $c$ in $X\setminus\{a,b\}$ is a singleton,
and the complement of this component in $X$ is connected. Removing $a$ from that
complement preserves connectedness, since replacing $a$ by $b$ is continuous.
The resulting set $X\setminus\{a,c\}$ contains $b$ and a fourth point. It is
therefore a nondegenerate connected set disjoint from $\{a,c\}$, a contradiction.

The complement of the pair contains at least two points and is disconnected.
Choose disjoint nonempty open sets $U,V$ partitioning it; they are open in $X$
because the pair is closed. The map that fixes $U$ and sends $V\cup\{a,b\}$ to
$a$ is continuous: the inverse image of an open set $O$ is $O\cup V$ if
$a\in O$, and $O\cap U$ otherwise. Its image $U\cup\{a\}$ is connected.
Interchanging $(U,a)$ with $(V,b)$ gives another connected set $V\cup\{b\}$. They are
disjoint and each has at least two points, again contradicting biconnectedness.
$\blacksquare$
