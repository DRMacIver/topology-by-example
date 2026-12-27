---
name: 'Homology of a space absorbing a circle'
order: 20
status: lean
lean: TopologyByExample.IdealPoint.homology_of_absorbs_circle
---
## Statement

If a nonempty space $Z$ is homeomorphic to $\mathbb T\times Z$,
then $H_n(Z;\mathbb Q)$ is nonzero for every $n\ge 0$.

## Proof

Nonemptiness gives the assertion in degree zero. In degree $n+1$
the rational homology of $\mathbb T\times Z$ splits as the direct sum
of $H_{n+1}(Z;\mathbb Q)$ and $H_n(Z;\mathbb Q)$. The second summand
is nonzero by induction. Transport across the homeomorphism. $\blacksquare$
