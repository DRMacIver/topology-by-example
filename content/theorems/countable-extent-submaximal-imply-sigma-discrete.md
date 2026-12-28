---
name: σ-discreteness of submaximal spaces of countable extent
kind: implication
hypotheses: [submaximal, countable-extent]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_extent
---
## Statement

Every [submaximal](../properties/submaximal.md) space of
[countable extent](../properties/countable-extent.md) is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Take the discrete set of isolated points together with the singletons
of the [countably many nonisolated points](countable-extent-submaximal-nonisolated.md).
$\blacksquare$
