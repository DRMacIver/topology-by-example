---
name: Dispersion sets in submaximal spaces of countable extent
kind: implication
hypotheses: [submaximal, countable-extent]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.SubmaximalSpace.dispersion_of_extent
---
## Statement

Every [submaximal](../properties/submaximal.md) space of
[countable extent](../properties/countable-extent.md) has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Delete the [countably many nonisolated points](countable-extent-submaximal-nonisolated.md).
The remaining subspace is discrete, hence totally disconnected.
$\blacksquare$
