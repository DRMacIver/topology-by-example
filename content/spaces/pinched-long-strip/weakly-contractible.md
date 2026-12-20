---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.weakContractible
---
The projection $p$ is a deformation retraction onto $K$. Keep every point
fixed until time $1$, then apply $p$. This is continuous since each open
set contains the inverse image under $p$ of its trace on $K$.

The strip $K$ in turn deformation retracts onto its bottom edge by
$$
(s,q(x,t))\longmapsto q(x,(1-s)t).
$$
This is well defined at the identified pair. It is continuous because
the product of $q$ with the identity on $I$ is a continuous surjection
from a compact space to a [Hausdorff space](compact.md), hence a quotient map.
The bottom edge is homeomorphic to the
[long circle](../long-circle/results/closed-long-ray-quotient.md),
since it too is the compact Hausdorff quotient identifying the endpoints
of $L$. Thus every map from a sphere deforms into the bottom edge and
then contracts by [weak contractibility of the long circle](../long-circle/weakly-contractible.md).
$\blacksquare$
