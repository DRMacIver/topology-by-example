---
name: Comparable points in an orbit of an Artinian space
kind: general
concerns:
  properties: [artinian, finitely-many-orbits]
status: lean
lean: TopologyByExample.ArtinianSpace.reverse_specializes
---
## Statement

In an [Artinian space](../properties/artinian.md), let $h$ be a
homeomorphism of the space onto itself. If $x \in \overline{\{h(x)\}}$,
then $h(x) \in \overline{\{x\}}$. Thus two points in the same
[orbit](../properties/finitely-many-orbits.md) that are comparable
in the specialisation preorder are topologically indistinguishable.

## Proof

Write $C = \overline{\{x\}}$. We have $C \subseteq h(C)$. Strict
inclusion would give a strictly increasing sequence of closed sets
$C,h(C),h^2(C),\ldots$ whose open complements have no minimal member.
Hence $h(C)=C$. Equality of singleton closures means the two points
belong to the same open sets. $\blacksquare$
