---
value: false
status: lean
lean: TopologyByExample.CofinitePoint.not_aspherical_euclSphere
lean_proof: "TopologyByExample.CofinitePoint.not_aspherical_euclSphere 2 le_rfl"
---
The [sphere](../sphere/index.md) is open in $E(S^2)$. Removing its north
pole leaves a plane by stereographic projection, and the plane contracts
to the origin along straight lines. The extension is
[T₁](../../theorems/cofinite-point-t1.md), since the sphere is
[metrizable](../sphere/metrizable.md). Hence the
[open inclusion induces injections on homotopy groups](../../theorems/contractible-overlap-homotopy.md)
by using the complement of the north pole in $E(S^2)$ as the other open
set. The sphere is [not aspherical](../sphere/aspherical.md), so neither
is the extension. $\blacksquare$
