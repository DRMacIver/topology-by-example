---
name: 'A dense compact subset gives countable pracompactness'
kind: general
concerns:
  properties: [countably-pracompact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.of_compact_dense
---
## Statement

A space with a dense compact subset is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

Every sequence in the compact subset has a cluster point there.
Each neighbourhood in the whole space restricts to a neighbourhood in
the subset, so this is also a cluster point in the whole space. $\blacksquare$
