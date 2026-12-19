---
name: Fixed points and dimension in locally connected Polish spaces with countable dispersion
origin: here
literature_search: We checked the available results on circle retracts, one-dimensional fixed-point spaces and countable dispersion, without finding a general reduction to the compact case or making an exhaustive literature search.
status: open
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
subspaces need not agree on their overlaps.
