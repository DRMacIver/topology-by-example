---
property: homeomorphism-fixed-point-property
value: true
status: lean
lean: TopologyByExample.DirectionalInterval.homeomorphismFixedPoint
lean_proof: 'TopologyByExample.DirectionalInterval.homeomorphismFixedPoint ι'
---
Let $h$ be a homeomorphism of $D^I$. The
[central cube](../results/central-cube.md) gives the continuous
selfmap $\Pi hC$ of $[0,1]^I$. It has a fixed point. Indeed,
for any finite set of coordinates, hold the rest at zero and
apply Brouwer's theorem to the projection onto these coordinates.
Thus the closed sets defined by the individual fixed-coordinate
equations have the finite intersection property. Compactness
of the cube gives a simultaneous solution $u$.

Since [homeomorphisms preserve centres](../results/invariant-centres.md),
$$
h(C(u))=C(\Pi hC(u))=C(u).
$$
Thus $C(u)$ is fixed. $\blacksquare$
