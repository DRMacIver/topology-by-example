---
property: connected
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.connected
lean_proof: TopologyByExample.BlowUp.Examples.Handled.connected k r
---
The [nine initial order complexes are rationally acyclic](../../order-complex-blow-ups/values/connected.md)
and the corresponding manifolds of pairs are path connected.
Their punctured versions are path connected too. Every point
away from the centre can be joined to the punctured open cell
along a path towards the centre, and that punctured cell is
path connected. Radially deforming the punctured manifold onto
the complement of the open simplex gives a path-connected first
end of the cylinder. The other end is the wedge of two spheres,
also path connected. The cylinder joins these two ends, giving
path connectedness of $C$.

Puncture $C$ at the centre of its marked cell. The same argument
gives path connectedness of the complement. The [blow-down](../../../theorems/blow-up-down.md)
identifies its preimage with this complement. Every point of the
exceptional divisor lies on a radius reaching that preimage,
so $T$ is path connected. $\blacksquare$
