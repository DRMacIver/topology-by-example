---
name: Copies of a connected space are not uniquely homogeneous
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

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. Then $D \times X$ is not [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Suppose it were. Then it is homogeneous, and so is $X$, as a homeomorphism mapping $(d, x)$ to $(d, y)$ acts on the slice of $d$ by a homeomorphism mapping $x$ to $y$. Take distinct $x, y \in X$ and a homeomorphism $g$ of $X$ with $g(x) = y$, and distinct $a, b \in D$. The homeomorphism acting by $g$ on the slice of $a$ and by the identity elsewhere is not the identity, yet like the identity it fixes $(b, x)$; this contradicts uniqueness. $\blacksquare$
