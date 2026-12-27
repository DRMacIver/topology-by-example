---
name: 'Open subspaces inherit σ-locally finite $\pi$-bases'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_isOpenEmbedding
---
## Statement

Every open subspace of a space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has such a $\pi$-base.

## Proof

Intersect the members of each family with the subspace and discard
the empty intersections. Local finiteness passes to these traces,
and each nonempty relatively open set already contains a member
of the original $\pi$-base because it is open in the ambient space. $\blacksquare$
