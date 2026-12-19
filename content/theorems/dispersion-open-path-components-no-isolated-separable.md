---
name: Separability from open path components and a countable dispersion set
kind: implication
hypotheses: [r0, has-countable-dispersion-set, open-path-components, ~has-isolated-point]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.separable_open
---
## Statement

An [$R_0$ space](../properties/r0.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
[open path components](../properties/open-path-components.md) and
[no isolated points](../properties/has-isolated-point.md)
is [separable](../properties/separable.md).

## Proof

A singleton path component would be an open singleton. Thus each point
can be joined to a distinct point by a path, making it a
[limit of a sequence in the dispersion set](dispersion-path-sequential-density.md).
The dispersion set is therefore dense. $\blacksquare$
