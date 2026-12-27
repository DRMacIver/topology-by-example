---
name: 'Paths in locally orderable spaces with dense isolated points'
kind: general
concerns:
  properties: [locally-orderable, totally-path-disconnected]
status: lean
lean: TopologyByExample.IsolatedSequences.ordered_paths
---
## Statement

A locally orderable space with dense isolated points is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Interiors of orderable neighbourhoods are generalized ordered
spaces. Since they are open, the isolated points remain dense
there, giving [total disconnectedness](dense-isolated-go-space.md).

For a path, each parameter has a connected neighbourhood mapping
into one such interior. The image of that neighbourhood is a
single point. The path is therefore locally constant and hence
constant by connectedness of the unit interval. $\blacksquare$
