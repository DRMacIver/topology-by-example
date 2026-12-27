---
name: 'External angle as a coordinate on a Jordan Julia set'
status: lean
lean: TopologyByExample.exists_homeomorph_juliaSet_of_isJordanCurve
order: 46
---
## Statement

If $J_c$ is a Jordan curve, landing of the external rays gives a
homeomorphism $L$ from the unit circle onto $J_c$ satisfying
$L(w^2)=f_c(L(w))$.

## Proof

Here $K_c$ is [a closed Jordan disc](../../filled-quadratic-julia-sets/results/simultaneous.md).
The exterior conformal parametrisation extends homeomorphically to the
circle by the Jordan domain case of Carathéodory's theorem. The exterior
Böttcher coordinate sends the polynomial to squaring. Taking radial
limits of this identity gives the formula. $\blacksquare$
