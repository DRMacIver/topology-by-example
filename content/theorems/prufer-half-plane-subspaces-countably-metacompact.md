---
name: 'Subspaces of the Prüfer half-plane are countably metacompact'
kind: general
status: lean
lean: TopologyByExample.Pruefer.countablyMetacompact_of_embedding
---
## Statement

Every space embedding in the
[Prüfer half-plane](../spaces/prufer-half-plane/index.md) is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Regard the space as a subspace of the half-plane. The boundary is
closed and metrizable, being a topological sum of Euclidean lines.
For each $n\ge 0$ the layer of points of height at least $1/(n+1)$
is also closed and metrizable. Indeed height is continuous in every
chart and the layer is a subspace of the Euclidean upper half-plane.

Intersecting with the given subspace gives a countable closed cover
by metrizable, hence countably metacompact, subsets. Apply the
[countable closed cover theorem](countably-metacompact-countable-closed-cover.md). $\blacksquare$
