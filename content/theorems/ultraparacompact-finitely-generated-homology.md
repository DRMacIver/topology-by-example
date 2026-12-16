---
name: 'Finite generation of homology for ultraparacompact spaces'
kind: general
concerns:
  properties: [ultraparacompact, finitely-generated-homology]
status: lean
lean: TopologyByExample.UltraparacompactSpace.fg_iff
---
## Statement

An [ultraparacompact](../properties/ultraparacompact.md) space has
[finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if it has finitely many connected components.

## Proof

By the [homotopy equivalence](ultraparacompact-component-equivalence.md)
with the totally disconnected component space, all positive homology
groups vanish and the degree-zero integral homology group is free
abelian on the connected components. Such a group is finitely generated
precisely when the set of generators in this basis is finite. $\blacksquare$
