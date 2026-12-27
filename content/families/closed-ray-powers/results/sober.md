---
name: 'Sobriety and reversed well-orders'
order: 26
status: lean
lean: TopologyByExample.RayPowers.sober_iff
---
## Statement

The power $X$ is [sober](../../../properties/sober.md)
if and only if every nonempty subset of $A$ has a greatest element.

## Proof

*Greatest elements give sobriety.* In a nonempty irreducible closed
set $C$ take the maximum $x_i$ of the values at each coordinate $i$.
Each ray condition $y_i\ge x_i$ defines an open set meeting $C$.
By irreducibility every finite intersection of these open sets meets
$C$, so the [cylinder base](cylinders.md) gives $x\in C$. The
[specialisation order](specialisation.md) shows $C=\overline{\{x\}}$.
Uniqueness follows from the [$T_0$ property](../values/t0.md).

*Sobriety forces greatest elements.* A sober space is
[well-filtered](../../../theorems/sober-implies-well-filtered.md).
Since $X$ is $T_0$, it is then a
[$d$-space](../../../theorems/well-filtered-t0-implies-d-space.md).
Apply the [constant function test](directed.md). $\blacksquare$
