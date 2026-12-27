---
name: 'The strip as a mapping cylinder'
status: lean
lean: TopologyByExample.RealJuliaStrip.isMappingCylinder
order: 1
---
## Statement

For $L>0$ put $b_L(t)=-2-Lt$. With
$\Sigma=\{-1,1\}^{\mathbb N}$ and the [sign coding](../../../families/quadratic-julia-sets/results/sign-coding.md)
$\pi_b$, the map
$$
 q_L:[0,1]\times\Sigma\longrightarrow S_L,\qquad
 (t,s)\longmapsto (b_L(t),\pi_{b_L(t)}(s))
$$
presents a [mapping cylinder](../../../theorems/cylinder-deformation.md).

## Proof

The coding is jointly continuous and covers each fibre, since the
[bounded orbits are precisely the Julia points](../../../families/filled-quadratic-julia-sets/results/real-orbits.md)
and each such orbit has a choice of weak signs. The parameter
covers $[-2-L,-2]$ exactly once. This gives a continuous surjection
from a compact space to a Hausdorff space, hence a quotient map.

At positive height $b_L(t)<-2$, where the sign map is a
[homeomorphism](../../../families/quadratic-julia-sets/results/real-homeomorphism.md).
Thus the only identifications occur at height zero, where the Julia
set is [the interval $[-2,2]$](../../../families/quadratic-julia-sets/results/interval.md). $\blacksquare$
