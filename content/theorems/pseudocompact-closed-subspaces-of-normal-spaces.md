---
name: Closed subspaces of normal pseudocompact spaces
kind: general
concerns: {properties: [normal, pseudocompact]}
status: lean
lean: TopologyByExample.PseudocompactSpace.closed
---
## Statement

Every closed subspace of a [normal](../properties/normal.md)
[pseudocompact](../properties/pseudocompact.md) space is pseudocompact.

## Proof

By the Tietze extension theorem, each continuous real function on
the closed subspace extends continuously to the whole space. The
extension is bounded by pseudocompactness, so its restriction is
bounded too. $\blacksquare$
