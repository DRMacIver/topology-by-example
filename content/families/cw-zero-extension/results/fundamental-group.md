---
name: The fundamental group comes from the rationally acyclic summand
status: lean
lean: TopologyByExample.CWZeroExtension.fundamentalGroup
order: 1
---
## Statement

For every $z\in Z$ there is an isomorphism $\pi_1(Z,z)\cong\pi_1(Y,q)$.

## Proof

If $C$ is present, shrink its vertical segments onto the
base and contract the base towards its left endpoint. This fixes $p$
throughout, giving a deformation retraction of $Z$ onto $X\vee Y$.

In a finite CW complex every vertex has an open neighbourhood contracting
to that vertex with the vertex fixed. For instance, start with the
vertex in the zero-skeleton. At each successive skeleton add the outer
half of each open cell in the directions whose boundary points map into
the previous neighbourhood. This is open by the attaching topology.
Push each such collar radially to its attaching locus and then use
the previous contraction. Only finitely many steps are needed for
[these complexes](../values/cw.md).

Both [$F$](../../../spaces/four-square-suspension-wedge/simply-connected.md)
and [$F\vee T$](../../../spaces/four-square-torsion-wedge/simply-connected.md)
are simply connected. Hence [inclusion of $Y$](../../../theorems/wedge-inclusion-fundamental-group.md)
induces an isomorphism at the common vertex. Change basepoint along a
path from $z$ to $p$ using [path connectedness](../values/connected.md).
$\blacksquare$
