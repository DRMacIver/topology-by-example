---
property: fixed-point-property
value: false
status: lean
lean: TopologyByExample.QuadraticJuliaSets.not_fixedPointProperty
when: [locally-connected, has-interior]
---
Each bounded complementary component of the [locally connected boundary](locally-connected.md)
is a Jordan domain, since $K_c$ has connected complement. Take the boundary of one such
component, an embedded circle in $J_c$. Its inverse parametrisation
[extends over $J_c$](../../../theorems/circle-extension-dimension-one.md) by normality
and [dimension at most one](dim-at-most-one.md). Compose the extension with the antipodal
map and then the parametrisation. A fixed point would have to be on the circle, where
the map acts without fixed points. $\blacksquare$
