---
name: Fixing a coordinate slice leaves the other coordinates unchanged
status: lean
lean: TopologyByExample.PseudoArcConstruction.support_cylinder
---
## Statement

Suppose a homeomorphism $e$ of a power $P^I$ of the pseudo-arc fixes
each point of the slice $y_i=p$. Then $e(y)_j=y_j$ for all $j\ne i$
and all $y$.

## Proof

For $j\ne i$, write $e(y)_j=g(y_k)$ by the
[coordinate formula](homeomorphisms-of-powers.md). On the given slice
the left side is $y_j$. If $k\ne j$, the right side stays fixed when
$y_j$ alone varies. Hence $k=j$ and $g$ agrees with the identity at
every point of $P$. $\blacksquare$
