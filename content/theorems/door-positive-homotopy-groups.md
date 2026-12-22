---
name: 'Positive homotopy groups of door spaces vanish'
kind: general
concerns:
  properties: [door, finite-fundamental-group, aspherical]
status: lean
lean: TopologyByExample.DoorSpace.subsingleton_homotopyGroup
---
## Statement

Every positive homotopy group of a [door space](../properties/door.md)
is trivial, at every base point.

## Proof

A path component is itself a door space, since sets open or closed
in the ambient space remain so on restriction. As a connected door
space it is [biconnected](connected-door-implies-biconnected.md), hence
[contractible](nonempty-path-connected-biconnected-implies-contractible.md).
Every based map from a positive-dimensional sphere has image in the
path component of the base point. Its based homotopy class is therefore
trivial already in that component. $\blacksquare$
