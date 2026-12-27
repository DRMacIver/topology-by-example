---
name: 'Open subspaces of almost P-spaces are almost P-spaces'
kind: general
concerns:
  properties: [almost-p-space]
status: lean
lean: TopologyByExample.AlmostPSpace.of_isOpenEmbedding
---
## Statement

Every open subspace of an [almost P-space](../properties/almost-p-space.md)
is an almost P-space.

## Proof

In an open subspace each relatively open set is open in the whole space.
Hence each relatively $G_\delta$ set is $G_\delta$ there too. If nonempty
it contains a nonempty open set, which is also relatively open. $\blacksquare$
