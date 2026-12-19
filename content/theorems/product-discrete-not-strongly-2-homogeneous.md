---
name: Copies of a connected space are not strongly 2-homogeneous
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

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. Then $D \times X$ is not [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Two distinct points of one slice cannot be mapped to points of two different slices. $\blacksquare$
