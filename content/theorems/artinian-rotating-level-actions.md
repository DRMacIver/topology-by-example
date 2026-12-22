---
name: Fixed-point-free rotations of finite levels
kind: general
concerns:
  properties: [artinian, t0, countable, finite, ultraconnected, connected, has-closed-point,
    has-cut-point, locally-finite, homeomorphism-fixed-point-property,
    finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MinChains.local_levels
---
## Statement

Among countably infinite [locally finite](../properties/locally-finite.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
spaces admitting a fixed-point-free homeomorphism, all four combinations
of [commutativity](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md)
occur for an infinite homeomorphism group.

The spaces can be taken connected and
[ultraconnected](../properties/ultraconnected.md), with neither
closed nor cut points. We may prescribe
[initial chains](artinian-minimal-chains.md) of any common finite
length at least two, with every point
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

Use the [sequence of finite levels](artinian-countable-level-actions.md),
starting directly with the first level and omitting the finite prefix.
In each level take $m$ three-point chains indexed by residues
modulo $m$. The links between neighbouring chains give commutativity,
while omitting them gives a nonabelian group. Take $m=3$ throughout
for torsion and $m=3,4,\ldots$ in succession otherwise.
The level actions are independent, so the group is infinite.

Rotation by one index simultaneously on every level moves every
point, since it changes the chain index even for the middle and
end points. The space is ultraconnected, so there is no
[closed point](ultraconnected-closed-point-implies-homeomorphism-fixed-point.md).
Now [lengthen the chains at the minimal points](artinian-minimal-chains.md).
All local and group properties persist, including failure of the
homeomorphism fixed-point property. The extension gives the
remaining assertions.
