---
name: The homotopy class of a homeomorphism
order: 8
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.self
---
## Statement

Every homeomorphism of $E$ is homotopic to the identity.

## Proof

Let $A$ lift a homeomorphism $f$ to the
[universal cover](covering.md). Lifting $f^{-1}$ with the
corresponding initial value gives the inverse of $A$.
Conjugation by $A$ defines an automorphism of the deck group,
hence is [inner](automorphisms.md), say by $t\in T$.
Thus $A$ and the deck translation by $t$ satisfy the same
equivariance condition
$$
H(gz)=(tgt^{-1})H(z).
$$
They lift $f$ and the identity respectively. Since $E$ is
[compact](../compact.md) and [Hausdorff](../topological-manifold.md)
and the universal cover is contractible, the
[comparison of equivariant lifts](../../../theorems/equivariant-lifts-homotopic.md)
gives the homotopy. $\blacksquare$
