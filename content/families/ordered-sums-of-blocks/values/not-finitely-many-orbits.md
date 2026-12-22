---
property: finitely-many-orbits
value: false
when: [reduced, rays]
status: lean
lean: TopologyByExample.WordSum.not_finitelyManyOrbitsSpace
---
Let $I$ be a block equal to $\omega$ or $\omega^*$. By the [description of the
homeomorphisms](../results/homeomorphisms.md), a homeomorphism maps $I$ to a block of the same kind
by the only isomorphism there is. So it preserves the number of elements of its block below a given
point, if $I=\omega$, or above it, if $I=\omega^*$. The points of $I$ therefore lie in different
orbits, and $I$ is infinite. $\blacksquare$
