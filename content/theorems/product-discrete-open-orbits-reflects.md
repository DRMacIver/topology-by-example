---
name: Open orbits pass from copies of a connected space to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.open-orbits
  - arg2.open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_open_orbits_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ has [open orbits](../properties/open-orbits.md), so does $X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Fix $d \in D$. If $h(d, x) = (d, y)$ then $h_d(x) = y$; and if $g(x) = y$, the homeomorphism acting by $g$ on every slice maps $(d, x)$ to $(d, y)$. So the orbit of $x$ in $X$ is the preimage of the orbit of $(d, x)$ under the continuous map $y \mapsto (d, y)$, and it is open. $\blacksquare$
