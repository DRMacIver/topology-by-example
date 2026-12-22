---
name: A weakly contractible path component of an Artinian H-space
kind: general
concerns:
  properties: [artinian, h-space, weakly-contractible]
status: lean
lean: TopologyByExample.ArtinianSpace.exists_weak_pathComponent
---
## Statement

Every [Artinian](../properties/artinian.md)
[H-space](../properties/h-space.md) has a
[weakly contractible](../properties/weakly-contractible.md) path component.

## Proof

Take the path component of the unit. It is an H-space under the
restricted multiplication. Indeed the product of this component with
itself is path connected and its image contains the unit. Each unit
homotopy also stays in the component since it traces a path at every
point.

The component is [Artinian as a subspace](subspace-artinian.md).
It is connected, so the
[weak contractibility theorem](artinian-connected-h-space-implies-weakly-contractible.md)
applies. $\blacksquare$
