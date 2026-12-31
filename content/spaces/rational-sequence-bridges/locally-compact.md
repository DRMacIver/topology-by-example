---
value: true
status: lean
lean: TopologyByExample.RationalSequenceBridges.locallyCompact
---
The first sheet $L$ is closed in the locally compact product
$R\times\mathbb R^2$, since the irrationals form a
[closed discrete set in $R$](../rational-sequence-topology/results/irrationals-closed-discrete.md)
and $R$ is [locally compact](../rational-sequence-topology/results/locally-compact.md).
The plane $P$ is locally compact too.

Each sheet maps closed sets to closed sets in the joined space.
Indeed, the preimage in the other sheet is a subset of the joining
points, and every such subset is closed. This follows from the
[continuous coordinate map](submetrizable.md) since the images of
distinct joining points have distance at least one.

At a given point take a compact neighbourhood in each sheet
containing it. Their union is compact and contains a neighbourhood
in the joined space. To see this, discard the closed remainder of
each such sheet outside the interior of its compact neighbourhood,
and discard any sheet missing the point. The space is Hausdorff by
the same coordinate map, so compact neighbourhoods suffice for
[local compactness](../../properties/locally-compact.md). $\blacksquare$
