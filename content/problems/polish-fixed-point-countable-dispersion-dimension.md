---
name: Fixed points and dimension in locally connected Polish spaces with countable dispersion
origin: here
literature_search: We checked the available results on circle retracts, one-dimensional fixed-point spaces and countable dispersion, without finding a general reduction to the compact case or making an exhaustive literature search.
status: solved-here
settled_by: In this setting, if paths between two points can avoid each listed point separately, a compact connected set through them avoids the entire list. This excludes circles and yields contractibility and the dimension bound.
lean:
  - declaration: TopologyByExample.FixedPointProperty.dimAtMostOne_of_cds
    statement: A locally connected completely metrizable space with a countable dispersion set and the fixed-point property has dimension at most one.
  - declaration: TopologyByExample.FixedPointProperty.contractible_of_cds
    statement: A locally connected completely metrizable space with a countable dispersion set and the fixed-point property is contractible.
studies: [polish-spaces]
properties: [locally-connected, has-countable-dispersion-set, fixed-point-property, dim-at-most-one, contractible, completely-metrizable, separable]
combinations:
  - [locally-connected, has-countable-dispersion-set, fixed-point-property, ~dim-at-most-one]
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md)
[Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and the [fixed-point property](../properties/fixed-point-property.md).
Must $X$ have [dimension at most one](../properties/dim-at-most-one.md)?

## Answer

Yes, even without separability. If two points can be joined by a path
avoiding each point of a countable set $D$ separately, then they lie in
a [compact connected set missing all of $D$](../theorems/fixed-point-countable-avoidance.md).
When $D$ is a dispersion set, this means that
for each pair of distinct points outside $D$,
[some point of $D$ separates that pair](../theorems/fixed-point-dispersion-separates.md).

An embedded circle would supply two distinct points outside $D$ that
can still be joined along the circle after any single deletion from $D$.
This excludes circles and yields both
[contractibility](../theorems/fixed-point-dispersion-contractible.md)
and the [dimension bound](../theorems/fixed-point-dispersion-dimension.md).

## Equivalent formulation

Must $X$ be [contractible](../properties/contractible.md)?
A positive answer gives the
[dimension bound](../theorems/polish-locally-connected-contractible-dispersion-dimension.md).
Conversely, the fixed-point property implies that $X$ is nonempty
and connected. It is [locally path connected](../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md).
In dimension at most one the fixed-point property forces
[trivial first homology](../theorems/dimension-one-fpp-trivial-first.md),
so the [contraction criterion](../theorems/dimension-one-trivial-first-contractible.md)
applies.

## The compact restriction

Each compact subspace inherits a countable dispersion set and therefore
has [dimension at most one](../theorems/sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).
If $X$ contains a circle, then [circle extension](../theorems/circle-extension-dimension-one.md)
gives a retraction onto it from each compact subspace containing it.
A retraction from all of $X$ would contradict the fixed-point property
by composition with a half-turn. Retractions chosen separately on compact
subspaces do not by themselves give compatible maps on their overlaps.
