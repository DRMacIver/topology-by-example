---
name: Compact neighbourhoods and category in CW-complexes
kind: general
concerns:
  properties: [cw-complex, baire, weakly-locally-compact]
status: lean
lean: TopologyByExample.CWComplexes.cw_baire_iff_dense_compact_nhds
---
## Statement

A [CW-complex](../properties/cw-complex.md) is
[Baire](../properties/baire.md) if and only if its points with
compact neighbourhoods form a dense set.

## Proof

In a Baire complex every nonempty open set contains a nonempty open
subset lying in some closed skeleton, since the skeleta give a
countable closed cover. A cell of highest dimension meeting this
subset cuts out a nonempty open part of it. The closed cell is a
compact neighbourhood of each point of that part.

Conversely, if the specified points are dense then every nonempty
open set contains a nonempty open subset lying inside a compact
Hausdorff subspace. This subset is Baire, so the intersection of
any countable family of dense open sets meets it. $\blacksquare$
