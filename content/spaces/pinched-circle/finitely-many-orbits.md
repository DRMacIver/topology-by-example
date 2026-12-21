---
value: true
status: lean
lean: TopologyByExample.EarringTorus.PinchedCircle.orbits
---
Take homeomorphisms $h,k$ of $I$ fixing both ends and a
homeomorphism $e$ of the earring fixing $o$. The formulas
$$
a(t)\mapsto a(k(t)),\qquad
c(r,t)\mapsto c(h(r),k(t)),\qquad d(t,z)\mapsto d(k(t),e(z))
$$
respect the identifications. The first is continuous since $a$ is
a quotient map. The formulas thus descend to a continuous map with
inverse obtained by using $h^{-1},k^{-1},e^{-1}$.

Each interval coordinate can be moved to $0,\frac12$ or $1$ by a
piecewise linear homeomorphism fixing both ends. The punctured
earring is [homeomorphic to $\mathbb N\times\mathbb R$](../hawaiian-earring/finitely-many-orbits.md).
Permutations and translations act transitively there and extend
over the one-point compactification fixing $o$. Thus the earring
coordinate can be moved to one of two points. Every point is on
the collar or an earring, so these finite choices suffice. $\blacksquare$
