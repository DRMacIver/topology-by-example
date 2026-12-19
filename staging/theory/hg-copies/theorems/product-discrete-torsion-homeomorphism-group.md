---
name: Torsion homeomorphism groups of finitely many copies of a connected space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~arg1.finite
  - ~arg2.torsion-homeomorphism-group
  - result.torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_torsion_homeomorphism_group
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D$ is finite and $X$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then so does $D \times X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Let $h$ be a homeomorphism of $D \times X$ and $k \geq 1$ the order of its permutation $\sigma$, which is finite because $D$ is. Then $g = h^k$ maps every slice onto itself, $g(d, x) = (d, g_d(x))$, and $g^n(d, x) = (d, g_d^n(x))$ for every $n$. Each $g_d$ has some finite order $n_d \geq 1$, so with $N = \prod_{d \in D} n_d$ we get $g^N = \mathrm{id}$ and $h^{kN} = \mathrm{id}$. $\blacksquare$
