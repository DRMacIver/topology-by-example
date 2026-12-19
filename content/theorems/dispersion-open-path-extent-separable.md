---
name: Separability from countable dispersion, open path components and countable extent
kind: implication
hypotheses: [r0, has-countable-dispersion-set, open-path-components, countable-extent]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.paths_extent
---
## Statement

Suppose $X$ is [R₀](../properties/r0.md) and has
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [open path components](../properties/open-path-components.md).
If $X$ has [countable extent](../properties/countable-extent.md), then $X$ is
[separable](../properties/separable.md).

## Proof

There are [at most countably many singleton path components](countable-extent-open-path-components-singletons.md).
Thus we can [complete a countable dispersion set to a countable dense set](dispersion-singleton-path-components-separable.md). $\blacksquare$
