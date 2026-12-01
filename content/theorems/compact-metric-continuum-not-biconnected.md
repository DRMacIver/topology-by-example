---
name: Nondegenerate compact metric continua are not biconnected
kind: general
status: lean
lean: TopologyByExample.not_biconnected_of_compact_metric
concerns:
  properties: [compact, connected, metrizable, biconnected]
---
## Statement

A nondegenerate compact connected metric space is not biconnected.

## Proof

Choose distinct points $x,y$ and put $r=d(x,y)/4$. The closed balls of
radius $r$ about these points are disjoint. The connected component of $x$
in its closed ball contains another point: apply
[boundary bumping](sierpinski-theorem.md) to the complement of the closed
ball, which contains $y$. The component meets the closure of that complement,
and hence contains a point outside the open ball of radius $r$ about $x$.
Since $r>0$, that point differs from $x$.

Exchanging the roles of $x$ and $y$ gives the same for $y$. Thus the two
closed balls contain disjoint nondegenerate connected subsets, contradicting
the [disjoint-subset criterion for biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
