---
name: "Separability from weak Lindelöfness and countable dispersion in locally connected R₀ spaces"
kind: implication
hypotheses: [r0, locally-connected, has-countable-dispersion-set, weakly-lindelof]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionComponents.weak_separable
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md)
[R₀](../properties/r0.md) space that is [weakly Lindelöf](../properties/weakly-lindelof.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Local connectedness makes the
[components open](locally-connected-implies-open-components.md).
Hence $X$ has [at most countably many isolated points](r0-open-components-weakly-lindelof-isolated.md).
Adding all these points to a countable dispersion set gives a countable
[dense set](locally-connected-dispersion-isolated-density.md). $\blacksquare$
