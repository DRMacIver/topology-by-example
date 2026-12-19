---
name: Strong local homogeneity passes from copies of a connected space to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.strongly-locally-homogeneous
  - arg2.strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_strongly_locally_homogeneous_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), so is $X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Fix $d \in D$, a point $x$ and an open set $W \ni x$ of $X$. The set $\{d\} \times W$ is open, so it contains an open $U \ni (d, x)$ such that any two points of $U$ are exchanged by a homeomorphism that is the identity off $U$. Let $V = \{y : (d, y) \in U\}$, an open subset of $W$ containing $x$. For $a, b \in V$ such a homeomorphism $h$ with $h(d, a) = (d, b)$ has $h_d(a) = b$, and $h_d$ is the identity off $V$. $\blacksquare$
