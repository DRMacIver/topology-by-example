---
name: Counting weak P-points in the remainder
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.many
---
## Statement

There are at least $2^{\mathfrak c}$ [weak $P$-points](weak-p-point-projection.md) in the
[remainder of the naturals](../spaces/stone-cech-remainder/index.md).

## Proof

Every ultrafilter on the naturals is a
[pushforward of such a point](weak-p-point-projection.md).
There are [$2^{\mathfrak c}$ ultrafilters](../spaces/stone-cech-naturals/results/cardinality.md) and only $\mathfrak c$
maps from the naturals to themselves. The product of two infinite
cardinals equals their maximum, so fewer points would not suffice. $\blacksquare$
