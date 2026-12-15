---
name: Two-pole extensions have covering dimension at most one
kind: transfer
operator: two-pole-extension
clauses:
  - [result.dim-at-most-one]
status: lean
lean: TopologyByExample.TwoPoleExtension.dimension
---
## Statement

Every [two-pole extension](../operators/two-pole-extension.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given a finite open cover, retain a
[subcover of at most two members](two-pole-extension-pair-subcover.md)
and replace all other members by the empty set. This is an open shrinking
of multiplicity at most two. $\blacksquare$
