---
name: 'Compact traces in $\Delta$-spaces and $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete, sequential]
status: lean
lean: TopologyByExample.CompactRefinements.compact_inter
---
## Statement

A sequentially closed subset of a
[$\Delta$-space](../properties/delta-set-space.md) or a
[$\sigma$-discrete space](../properties/sigma-discrete.md)
has compact intersection with each compact set.

## Proof

Apply the [inverse image result](compact-clusters-preimage.md)
to the inclusion of a compact subspace. The resulting subspace is
countably compact. It inherits the corresponding hypothesis, so
it is compact in the
[$\Delta$ case](countably-compact-delta-set-space-imply-compact.md)
and in the
[$\sigma$-discrete case](countably-compact-sigma-discrete-imply-compact.md).
$\blacksquare$
