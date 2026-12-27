---
name: 'Changing the length preserves the dynamics'
status: lean
lean: TopologyByExample.RealJuliaStrip.exists_conjugacy
order: 2
---
## Statement

For $L,R>0$ there is a homeomorphism $S_L\to S_R$ taking
$q_L(t,s)$ to $q_R(t,s)$ in the [cylinder coordinates](cylinder.md).
It commutes with the map $(b,x)\mapsto(b,x^2+b)$.

## Proof

At height zero the two parametrisations agree, since each uses
$\pi_{-2}$. Hence they give the same identifications and the
[cylinder comparison theorem](../../../theorems/cylinder-comparison.md)
supplies the homeomorphism. Iteration [shifts the signs](../../../families/quadratic-julia-sets/results/sign-shift.md)
and leaves the height unchanged on both sides. $\blacksquare$
