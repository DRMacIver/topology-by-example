---
name: A disjoint sum of at least two copies of a connected space with at least two points is not strongly 2-homogeneous
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_not_strongly_2_homogeneous
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. Then $D \times X$ is [not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Two distinct points of one slice cannot be mapped to points of two different slices. $\blacksquare$
