---
name: A disjoint sum of at least two copies of a connected space with at least two points is not uniquely homogeneous
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_not_uniquely_homogeneous
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. Then $D \times X$ is [not uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Suppose the product is uniquely homogeneous. It is homogeneous, so [the factor $X$ is homogeneous](product-discrete-homogeneous-reflects.md). Take distinct $x,y\in X$ and a homeomorphism $g$ with $g(x)=y$. For distinct $a,b\in D$, act by $g$ on $\{a\}\times X$ and by the identity elsewhere. This is a homeomorphism since the copy is clopen. It differs from the identity but both maps fix $(b,x)$, contradicting uniqueness. $\blacksquare$
