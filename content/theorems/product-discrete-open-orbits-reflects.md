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

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Fix $d \in D$. If $h(d, x) = (d, y)$ then $h_d(x) = y$. Moreover, if $g(x) = y$, the homeomorphism acting by $g$ on every slice maps $(d, x)$ to $(d, y)$. So the orbit of $x$ in $X$ is the preimage of the orbit of $(d, x)$ under the continuous map $y \mapsto (d, y)$, and it is open. $\blacksquare$
