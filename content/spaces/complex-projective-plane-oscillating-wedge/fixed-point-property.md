---
value: true
status: lean
lean: TopologyByExample.ComplexPlaneWitnesses.PlaneOsc.fpp
---
The [complex projective plane has the fixed-point
property](../complex-projective-plane/fixed-point-property.md).

The [contractible](../oscillating-cylinder/contractible.md) oscillating cylinder is a compact
CW-complex, so it [also has the fixed-point
property](../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).

The [wedge argument](../../theorems/wedge-fixed-point-property.md) applies at these attaching
points. Given a continuous self-map $f$, choose a summand containing $f(g)$, where $g$ is the
common vertex. Restrict $f$ to that summand and retract the other summand to $g$. The composite
has a fixed point. Away from $g$ such a point is fixed by $f$, and at $g$ the composite agrees
with $f$. $\blacksquare$
