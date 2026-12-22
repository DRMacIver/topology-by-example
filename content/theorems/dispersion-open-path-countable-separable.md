---
name: Separability from countable dispersion, open path components and a countable homeomorphism group
kind: implication
hypotheses: [r0, has-countable-dispersion-set, countable-homeomorphism-group, open-path-components]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionPathDensity.paths_countable
---
## Statement

Suppose $X$ is [R₀](../properties/r0.md) and has
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [open path components](../properties/open-path-components.md).
If $X$ has [a countable homeomorphism group](../properties/countable-homeomorphism-group.md), then $X$ is
[separable](../properties/separable.md).

## Proof

There are [only finitely many singleton path components](open-path-components-finite-singleton-paths.md).
Thus we can [complete a countable dispersion set to a countable dense set](dispersion-singleton-path-components-separable.md). $\blacksquare$
