---
name: Homeomorphisms of hyperconnected irresolvable spaces fix a nonempty open set pointwise
kind: general
concerns:
  properties: [hyperconnected, resolvable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.exists_open_fixed_of_preirreducible
---
## Statement

Every homeomorphism of a [hyperconnected](../properties/hyperconnected.md)
[irresolvable](../properties/resolvable.md) space onto itself fixes
some nonempty open set pointwise.

## Proof

Let $h$ be such a homeomorphism. Choose a set $A$ disjoint from $h(A)$
such that [all the points moved by $h$](maximal-displacement.md) lie in
$A\cup h(A)\cup h^{-1}(A)$. If $A$ were dense, $A$ and $h(A)$ would be
two disjoint dense sets. Thus some nonempty open set $U$ misses $A$.

By hyperconnectedness the open set $U\cap h(U)\cap h^{-1}(U)$
is nonempty. It misses $A\cup h(A)\cup h^{-1}(A)$, so $h$ fixes all
its points. $\blacksquare$
