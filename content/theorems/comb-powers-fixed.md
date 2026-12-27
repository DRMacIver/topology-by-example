---
name: 'Fixed points on powers of the comb'
kind: general
status: lean
lean: TopologyByExample.HomogeneousSigma.comb_power_fixed
concerns:
  properties: [fixed-point-property]
---
## Statement

Every power of the [comb space](../spaces/comb-space/index.md)
has the fixed-point property.

## Proof

Write $C$ for the comb and use its usual planar metric given by the
maximum of the two coordinate distances. Embed $C$ in the bottom
face of the cube $[0,1]^3$. The
[approximation of the comb cylinder](../spaces/rigid-compact-comb-attachment/fixed-point-property.md)
gives continuous maps from the cube to $C\times[0,1]$ moving
points of the cylinder by less than any prescribed positive error.
Projecting the image to $C$ preserves the error bound on the bottom
face. Since $C$ is [compact](../spaces/comb-space/compact.md),
the [approximation theorem for powers](fixed-points-powers-approximate-retract.md)
applies. $\blacksquare$
