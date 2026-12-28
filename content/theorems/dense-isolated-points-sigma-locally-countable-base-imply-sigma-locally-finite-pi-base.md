---
name: A σ-locally finite $\pi$-base from dense isolated points and locally countable layers
kind: implication
hypotheses: [sigma-locally-countable-base, dense-isolated-points]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.piBase_of_denseIsolated
---
## Statement

Every space with [dense isolated points](../properties/dense-isolated-points.md)
and a [σ-locally countable base](../properties/sigma-locally-countable-base.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Every nonempty open set contains an open singleton. It meets only
countably many members of the given base since that base is
[point-countable](sigma-locally-countable-base-implies-point-countable-base.md).
Apply the [criterion for a σ-locally finite $\pi$-base](sigma-locally-countable-base-pi-base-criterion.md).
$\blacksquare$
