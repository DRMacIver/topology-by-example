---
name: Two copies of a rigid connected space have an abelian homeomorphism group
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - arg1.at-least-three-points
  - ~arg2.rigid
  - result.abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_abelian_homeomorphism_group
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D$ has at most two points and $X$ is [rigid](../properties/rigid.md), the homeomorphism group of $D \times X$ is [abelian](../properties/abelian-homeomorphism-group.md).

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. If $X$ is rigid, every $h_d$ is the identity, so $h(d, x) = (\sigma(d), x)$ and $h \mapsto \sigma$ is an injective homomorphism into the symmetric group of $D$, which is abelian because $D$ has at most two points. $\blacksquare$
