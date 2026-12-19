---
name: Finitely many orbits pass from copies of a connected space to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_finitely_many_orbits_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ has [finitely many orbits](../properties/finitely-many-orbits.md), so does $X$.

## Proof

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. Let $S$ be a finite set meeting every orbit of $D \times X$, and let $S_2$ be the set of second coordinates of its points. Given $x \in X$ and $d \in D$, some homeomorphism $h$ maps a point $(e, s)$ of $S$ to $(d, x)$; then $h_e(s) = x$. So the finite set $S_2$ meets every orbit of $X$. $\blacksquare$
