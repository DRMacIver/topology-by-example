---
name: The homotopy class of each homeomorphism
order: 9
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.self
---
## Statement

Every homeomorphism of $E$ is homotopic to the identity.

## Proof

Lift a homeomorphism $f$ to a homeomorphism $F$ of the
[universal cover](covering.md), using a lift of $f^{-1}$ with
matching initial value for its inverse. Conjugation by $F$
induces an [inner automorphism](automorphisms.md) of the deck
group. Thus some $t\in T$ satisfies
$$
F(gz)=tgt^{-1}F(z)\qquad(g\in T).
$$
The deck transformation by $t$ is a lift of the identity with
the same equivariance. The [comparison of equivariant lifts](../../../theorems/equivariant-lifts-homotopic.md)
now applies because $E$ is [compact](../compact.md) and
[Hausdorff](../topological-manifold.md), with contractible
universal cover. $\blacksquare$
