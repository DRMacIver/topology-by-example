---
name: Aspherical Artinian H-spaces with abelian fundamental groups have nonzero Euler characteristic
kind: implication
hypotheses: [artinian, aspherical, abelian-fundamental-group, h-space]
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.ArtinianSpace.not_euler_of_unit
---
## Statement

An [aspherical](../properties/aspherical.md)
[Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
with [abelian fundamental groups](../properties/abelian-fundamental-group.md)
cannot have [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

All fundamental groups are
[finitely generated](artinian-implies-finitely-generated-fundamental-group.md).
If the Euler characteristic were zero, the
[component criterion](aspherical-abelian-euler-zero-path-components.md)
would make each fundamental group infinite. But the space has a
[weakly contractible component](artinian-h-space-weakly-contractible-component.md),
which is [simply connected](weakly-contractible-implies-simply-connected.md).
Its points have trivial fundamental group in the whole space.
$\blacksquare$
