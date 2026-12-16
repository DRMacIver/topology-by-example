---
name: 'Ultraparacompact spaces are aspherical'
kind: implication
hypotheses: [ultraparacompact]
conclusion: aspherical
status: lean
lean: TopologyByExample.UltraparacompactSpace.aspherical
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space is
[aspherical](../properties/aspherical.md).

## Proof

The [homotopy equivalence](ultraparacompact-component-equivalence.md)
with the totally disconnected component space induces isomorphisms on
higher homotopy groups. All maps from spheres of positive dimension
into the component space are constant. $\blacksquare$
