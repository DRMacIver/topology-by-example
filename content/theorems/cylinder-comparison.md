---
name: 'Mapping cylinders with the same identifications'
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.exists_homeomorph
---
## Statement

Suppose $q:[0,1]\times K\to X$ and $r:[0,1]\times K\to Y$
are [mapping cylinder presentations](cylinder-deformation.md).
If $q(0,s)=q(0,s')$ exactly when $r(0,s)=r(0,s')$, there is a
homeomorphism $X\to Y$ taking $q(t,s)$ to $r(t,s)$ for all $t,s$.

## Proof

All positive-height representatives are unique. The two quotient maps
therefore have exactly the same fibres. Each factors continuously through
the other, and surjectivity makes the induced maps mutual inverses. $\blacksquare$
