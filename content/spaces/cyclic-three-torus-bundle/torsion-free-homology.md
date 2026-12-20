---
value: true
status: lean
lean: TopologyByExample.CWFlat.homology
---
Take the images in $M$ of the strips $(-1/2,1/2)\times T$ and
$(0,1)\times T$. Each retracts to a fibre, and their intersection has
two components, each retracting to a fibre. On the component at negative
times in the first strip, adding one to the time applies $c$ to the
fibre. On the other component no change is needed. In degree $n$ the
Mayer–Vietoris map to the sum of the groups of the two strips is
$$
(u,v)\longmapsto(u+v,-c_*u-v),\qquad u,v\in H_n(T;\mathbb Z).
$$
Its cokernel is the cokernel of $c_*-1$, by adding the two target
coordinates and eliminating the first.

The torus has free integral homology. In degrees zero and three $c_*$
is the identity, since it has cube one on an infinite cyclic group.
In degrees one and two $c_*$ cyclically permutes a basis. Use the three
coordinate circles, or the three tori with coordinates ordered as
$(1,2),(2,3),(3,1)$. In either case the image of $c_*-1$ is exactly
the kernel of the coordinate sum. The cokernel is therefore free in
every degree. Exactness makes $H_n(M;\mathbb Z)$ an extension of a
subgroup of a free abelian group by this cokernel. It has no torsion. $\blacksquare$
