---
property: euler-characteristic-zero
value: true
status: lean
lean: TopologyByExample.CWZeroExtension.euler
lean_proof: "TopologyByExample.CWZeroExtension.euler m s o"
---
Each [attachment to $X$](connected.md) is rationally acyclic and thus
[has Euler characteristic one](../../../theorems/rationally-acyclic-euler-value.md).
Identifying two vertices reduces the total number of zero-cells by one
and leaves the [other cells](cw.md) unchanged. Thus $\chi(Z)=\chi(X)$.
This is zero for both
[$F$](../../../spaces/four-square-suspension-wedge/euler-characteristic-zero.md)
and [$F\vee T$](../../../spaces/four-square-torsion-wedge/euler-characteristic-zero.md). $\blacksquare$
