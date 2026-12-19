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

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Let $S$ be a finite set meeting every orbit of $D \times X$, and let $S_2$ be the set of second coordinates of its points. Given $x \in X$ and $d \in D$, some homeomorphism $h$ maps a point $(e, s)$ of $S$ to $(d, x)$. Then $h_e(s) = x$. So the finite set $S_2$ meets every orbit of $X$. $\blacksquare$
