---
name: Isolated points near a point with cocountable neighbourhoods
kind: general
concerns:
  properties: [baire, t2]
status: lean
lean: TopologyByExample.DeletedSquare.dense_isolated
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[Baire](../properties/baire.md) space. If there is a point $p$
whose every neighbourhood has countable complement, then the
isolated points of $X$ are dense.

## Proof

Suppose a nonempty open set $U$ misses the isolated points. Then
$U$ contains some $x\ne p$, since otherwise $U=\{p\}$. Separate
$x$ and $p$ by disjoint open sets and intersect the one containing
$x$ with $U$. The resulting nonempty open set is countable since
it misses a neighbourhood of $p$. It is a countable union of
nowhere dense singletons, contradicting the Baire property. $\blacksquare$
