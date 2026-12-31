---
name: Each orbit meets only finitely many parts of an open partition under periodic homeomorphisms
kind: general
concerns:
  properties: [torsion-homeomorphism-group, finitely-many-orbits]
status: lean
lean: TopologyByExample.ClopenPartitions.finite_orbit_labels
---
## Statement

Suppose the homeomorphism group of $X$ is [torsion](../properties/torsion-homeomorphism-group.md).
For any locally constant function $f\colon X\to I$ and any $p\in X$,
the set of values $f(h(p))$ over all homeomorphisms $h$ of $X$ is finite.

## Proof

Otherwise, for each $n\ge 1$ and each $i\in \mathbb Z/n\mathbb Z$
choose a homeomorphism $h_{n,i}$ so that the points $h_{n,i}(p)$
belong to pairwise distinct fibres $A_{n,i}$ of $f$.
These fibres are clopen. For each $n$ the set
$$
B_n=\bigcap_{i\in\mathbb Z/n\mathbb Z} h_{n,i}^{-1}[A_{n,i}]
$$
is a clopen neighbourhood of $p$.

On $h_{n,i}[B_n]$ act by $h_{n,i+1}\circ h_{n,i}^{-1}$ and
fix every other point outside the union of these sets. This cycles the
sets $h_{n,i}[B_n]$ for each $n$. It defines a homeomorphism, since
each open fibre contains at most one such clopen set and both the map
and its inverse are continuous on each fibre. The point $h_{n,0}(p)$
has period $n$ for every $n$, so this homeomorphism has infinite
order. $\blacksquare$
