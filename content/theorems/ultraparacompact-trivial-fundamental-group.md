---
name: 'Ultraparacompact spaces have trivial fundamental groups'
kind: general
concerns:
  properties: [ultraparacompact, finite-fundamental-group, abelian-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.UltraparacompactSpace.fundamental
---
## Statement

At every basepoint of an [ultraparacompact](../properties/ultraparacompact.md)
space the fundamental group is trivial.

## Proof

The [homotopy equivalence](ultraparacompact-component-equivalence.md)
with the space of components induces an isomorphism on fundamental
groups. The component space is totally disconnected, so every loop in
it is constant. $\blacksquare$
