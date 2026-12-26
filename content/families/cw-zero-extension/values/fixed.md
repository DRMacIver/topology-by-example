---
property: fixed-point-property
value: true
status: lean
lean: TopologyByExample.CWZeroExtension.fixed
lean_proof: "TopologyByExample.CWZeroExtension.fixed m s o"
---
Both [$F$](../../../spaces/four-square-suspension-wedge/fixed-point-property.md)
and [$F\vee T$](../../../spaces/four-square-torsion-wedge/fixed-point-property.md)
have the fixed-point property. All [other summands](connected.md) are
rationally acyclic, so they have the
[fixed-point property by the Lefschetz theorem](../../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).

Suppose $f:Z\to Z$ moves $p$. Take the summand containing $f(p)$,
restrict $f$ to that summand, and collapse all the other summands
to $p$. This self-map still moves $p$. A fixed point of it is
therefore away from $p$, where the retraction has singleton fibres,
and hence is fixed by $f$. $\blacksquare$
