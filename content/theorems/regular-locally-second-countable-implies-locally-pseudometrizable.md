---
name: "Regularity and local second countability give local pseudometrizability"
kind: implication
hypotheses: [regular, locally-second-countable]
conclusion: locally-pseudometrizable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.locallyPseudoMetrizable
---
## Statement

Every [regular](../properties/regular.md)
[locally second countable](../properties/locally-second-countable.md) space
is [locally pseudometrizable](../properties/locally-pseudometrizable.md).

## Proof

Every second countable neighbourhood is regular in its subspace
topology. The pseudometric form of Urysohn's metrization theorem gives
a compatible pseudometric on it. $\blacksquare$
