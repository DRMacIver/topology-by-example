---
name: The common fixed point on the trunk
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
  spaces: [gate-space]
status: lean
lean: TopologyByExample.Gate.fixed_of_local
---
## Statement

On the [gate space](../spaces/gate-space/index.md) every locally
injective continuous surjection fixes the outer end $q$ of the trunk,
at $r=h=1$, and takes no other point to $q$.

## Proof

The open set $rh>1/2$ lies in the trunk. At intermediate height an
active index would satisfy $i>x_0\ge0$, so $r(1+i+x_i)\le1$ would
force $r\le1/2$. On this open set $-r$ is an
[injective coordinate with a minimum](one-sided-coordinate-no-branches.md)
at $q$.

Every other point admits two branches. Use both directions on the
trunk at an interior point. At the apex use the trunk and a radius
of the lower face. At $r>0$ and $h<1$, hold the radius, height,
weights and parameter $x$ fixed. Select a cell of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md)
whose rational interval contains its designated $x_i$. The complex
coordinate of that cell can vary along a line. This line stays
injective in the gate space since $r(1-h)>0$.

Thus $q$ is the [unique point without two branches](two-branches-fixed-point.md).
$\blacksquare$
