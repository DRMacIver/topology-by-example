---
name: Bihomogeneity of copies of a connected space passes to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.bihomogeneous
  - arg2.bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_bihomogeneous_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ is [bihomogeneous](../properties/bihomogeneous.md), so is $X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Fix $d \in D$. A homeomorphism $h$ interchanging $(d, x)$ and $(d, y)$ has $h_d(x) = y$ and $h_d(y) = x$. $\blacksquare$
