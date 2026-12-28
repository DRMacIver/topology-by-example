---
name: Commutativity of fundamental groups for path connected nodec spaces of Euler characteristic zero
kind: implication
hypotheses: [nodec, path-connected, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.abelian_of_euler
---
## Statement

A [path connected](../properties/path-connected.md)
[nodec](../properties/nodec.md) space with
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Fix a basepoint $x$. The space is [aspherical](nodec-implies-aspherical.md)
and its fundamental groups [admit partial lifts](nodec-implies-torsion-free-homology.md).
Thus its [first Betti number is one](partial-lifts-aspherical-euler-zero-betti-one.md).
The fundamental group at $x$ is [free](nodec-free-fundamental-groups.md),
so it is [cyclic](free-fundamental-group-betti-one-cyclic.md) and hence
abelian. $\blacksquare$
