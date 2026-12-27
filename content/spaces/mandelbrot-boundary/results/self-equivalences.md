---
name: 'Self-homotopy equivalences are homeomorphisms'
status: lean
lean: TopologyByExample.MandelbrotBoundary.isHomeomorph_homotopyEquiv
order: 30
---
## Statement

Any homotopy equivalence $B\to B$ is a homeomorphism.

## Proof

For a homotopy equivalence and a homotopy inverse, both composites
belong to the component of the identity in the mapping space, since
a homotopy gives a path there. This component is a
[singleton](injections.md), so both composites are identities. $\blacksquare$
