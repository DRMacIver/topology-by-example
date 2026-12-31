---
name: 'The dense sets of a nondegenerate hyperconnected biconnected T₁ space form an ultrafilter'
kind: general
concerns:
  properties: [hyperconnected, biconnected, t1]
status: lean
lean: TopologyByExample.CantorUltrafilter.dense_filter
---
## Statement

In a [T₁](../properties/t1.md) [hyperconnected](../properties/hyperconnected.md)
[biconnected](../properties/biconnected.md) space with at least two
points, the dense sets form an ultrafilter.

## Proof

Every dense set is hyperconnected, since two open sets meeting it
have nonempty open intersection, which it must meet. It has at least
two points by T₁. By the
[interior theorem](biconnected-hyperconnected-interior.md), it contains
a nonempty open set. The converse holds by hyperconnectedness.

Thus dense sets are closed under finite intersections and supersets
and exclude the empty set. If $A$ is not dense, its complement contains
a nonempty open set and hence is dense. This proves the ultrafilter
property. $\blacksquare$
