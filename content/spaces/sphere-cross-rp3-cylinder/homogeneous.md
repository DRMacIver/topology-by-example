---
value: false
status: lean
lean: TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cylinder
---
The maps $(x,t)\mapsto (x,\max(t,s))$ approach the identity as $s\to 0$
and omit the whole lower end for $s>0$.

In contrast, an interior point has a coordinate neighbourhood in which
it is the centre of a closed cube $Q=[-1,1]^n$. Every sufficiently small
perturbation $f$ of the identity takes $Q$ into the chart and satisfies
$\lVert f(v)-v\rVert_\infty<1$ there. Brouwer's fixed-point theorem
applied to $v\mapsto v-f(v)$ gives a point with $f(v)=0$. Thus no
homeomorphism can take the centre to a point at the lower end, since
conjugation would transfer the perturbations. $\blacksquare$
