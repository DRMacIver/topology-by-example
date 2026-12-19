---
name: Separability of path connected R₀ spaces with a countable dispersion set
kind: implication
hypotheses: [r0, has-countable-dispersion-set, path-connected]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.separable_path
---
## Statement

Every [path connected](../properties/path-connected.md) [$R_0$ space](../properties/r0.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

A space with at most one point is itself countable. Otherwise every
point is joined by a path to a distinct point. Thus every point is a
[limit of a sequence in the dispersion set](dispersion-path-sequential-density.md),
so that countable set is dense. $\blacksquare$
