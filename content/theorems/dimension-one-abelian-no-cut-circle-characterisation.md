---
name: "Recognising the circle by its fundamental group and lack of cut points"
kind: characterisation
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, abelian-fundamental-group, ~has-cut-point]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_abelian_no_cut
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space
of [covering dimension at most one](../properties/dim-at-most-one.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md)
and no [cut point](../properties/has-cut-point.md) is homeomorphic to
the [circle](../spaces/circle/index.md).

## Proof

The absence of cut points gives an
[embedded circle](no-cut-point-contains-circle.md). If its image were
proper, there would be a [second embedded circle](proper-circle-incomparable-circle.md)
with neither circle contained in the other. The space is [path connected](connected-locally-path-connected-implies-path-connected.md),
so the abelian fundamental
group forces [comparability](dimension-one-abelian-circles-comparable.md),
so the first circle fills the space. $\blacksquare$
