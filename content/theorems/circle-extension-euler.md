---
name: A suspension with the homotopy type of the pseudocircle
kind: transfer
operator: circle-extension
clauses:
  - [result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.CircleExtension.euler
lean_proof: TopologyByExample.CircleExtension.euler X
---
## Statement

The [extension by an asymmetric suspension](../operators/circle-extension.md)
of any space $X$ has the homotopy type of the
[pseudocircle](../spaces/pseudocircle/index.md). In particular, it has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

First collapse the two comparable poles of the
[asymmetric suspension](../operators/asymmetric-suspension.md)
to the lower one, leaving the two-pole extension of
$X^{\triangledown}\sqcup\{\ast\}$. Then collapse $X^{\triangledown}$
to its excluded point $o$ and fix the other points. Each map is
continuous by the description of open sets. Each takes every point
to a specialisation of itself, so keeping the identity until time one
and applying the map at time one gives a deformation retraction.

The remaining two poles each have a smallest neighbourhood consisting
of that pole and the two open points $o,\ast$. This is exactly the
pseudocircle. Its [Euler characteristic is zero](../spaces/pseudocircle/euler-characteristic-zero.md).
$\blacksquare$
