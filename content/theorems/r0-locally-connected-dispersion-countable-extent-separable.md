---
name: "Separability from countable extent and countable dispersion in locally connected R₀ spaces"
kind: implication
hypotheses: [r0, locally-connected, has-countable-dispersion-set, countable-extent]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionComponents.extent_separable
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md)
[R₀](../properties/r0.md) space of [countable extent](../properties/countable-extent.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Local connectedness makes the
[components open](locally-connected-implies-open-components.md).
Hence $X$ has [at most countably many isolated points](r0-open-components-countable-extent-isolated.md).
Adding all these points to a countable dispersion set gives a countable
[dense set](locally-connected-dispersion-isolated-density.md). $\blacksquare$
