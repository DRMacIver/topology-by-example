---
name: 'Simultaneous coordinates for a disc and its boundary'
status: lean
lean: TopologyByExample.simultaneous_homeomorph_of_isJordanCurve_juliaSet
order: 11
when: [jordan]
---
## Statement

If $J_c$ is a Jordan curve, there is a homeomorphism of the plane
taking the unit circle to $J_c$ and the closed unit disc to $K_c$.

## Proof

The Jordan–Schoenflies theorem gives the homeomorphism on the plane
carrying the circle to $J_c$. It takes the open disc to the bounded
complementary domain. The exterior of $K_c$ is connected and unbounded,
so it lies in the other domain. This other domain cannot also meet
$\operatorname{int}K_c$, since its points are off the boundary of $K_c$.
Thus the bounded domain together with $J_c$ is precisely $K_c$. $\blacksquare$
