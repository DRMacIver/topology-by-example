---
property: aspherical
value: false
status: lean
lean: TopologyByExample.CWZeroExtension.notAspherical
lean_proof: "TopologyByExample.CWZeroExtension.notAspherical m s o"
---
Collapsing all other summands gives a retraction to $X$, so the maps
$\pi_n(X,p)\to\pi_n(Z,p)$ are injective. If $Z$ were aspherical then
$X$ would also be aspherical. Being [simply connected](connected.md),
it would then be [acyclic](../../../theorems/simply-connected-aspherical-implies-acyclic.md),
hence [rationally acyclic](../../../theorems/acyclic-implies-rationally-acyclic.md).
Its Euler characteristic would be
[one](../../../theorems/rationally-acyclic-euler-value.md), contradicting
[$\chi(X)=0$](euler.md). $\blacksquare$
