---
name: Dimension of contractible Polish spaces with countable dispersion
origin: here
literature_search: We checked the available results on countable dispersion, circle extension and unique arcs, but have not made a systematic literature search for the case without local connectedness.
status: open
studies: [polish-spaces]
properties: [contractible, has-countable-dispersion-set, dim-at-most-one, locally-connected, sigma-compact, completely-metrizable, separable]
combinations:
  - [contractible, has-countable-dispersion-set, ~dim-at-most-one]
notes: [notes/polish-spaces-study/2026-12-19.md]
lean:
  - declaration: TopologyByExample.DendriteTheory.noSimpleClosedCurve_of_contractible_cds
    statement: A contractible Hausdorff space with a countable dispersion set contains no embedded circle.
  - declaration: TopologyByExample.DendriteTheory.dimAtMostOne_of_contractible_cds_closed_cover
    statement: A contractible Polish space with a countable dispersion set has dimension at most one if it has a countable closed cover in which each piece is either compact or connected and locally connected.
---
## Statement

Does every [contractible](../properties/contractible.md)
[Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
have [covering dimension at most one](../properties/dim-at-most-one.md)?

## Restrictions on a counterexample

A counterexample must fail both
[local connectedness](../theorems/polish-locally-connected-contractible-dispersion-dimension.md)
and [$\sigma$-compactness](../theorems/sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).

More generally, it cannot have a
[countable closed cover](../theorems/contractible-dispersion-closed-cover.md)
in which each piece is either compact or connected and locally connected.
Yet even in a counterexample there would be a
[dense $G_\delta$ set](../theorems/polish-dispersion-path-neighbourhoods.md)
of points with arbitrarily small closed path connected neighbourhoods.

The obstruction to an embedded circle survives without either assumption.
A contraction of a circle inside the space would have compact image.
That image inherits a countable dispersion set, so its dimension is at
most one. By [circle extension](../theorems/circle-extension-dimension-one.md)
the inverse parametrisation would extend over the image, giving a
contraction of the circle in itself.

The difficulty is passing from this restriction on compact subspaces
to a bound on the whole space. In the locally connected case the proof
uses open components of narrow strips of a continuous function to build
clopen bases on two complementary subspaces. The proof uses local connectedness to ensure that every component
of an open strip is open.
