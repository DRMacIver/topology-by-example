---
name: Locally Lindelöf submaximal spaces are σ-discrete
kind: implication
hypotheses: [submaximal, locally-lindelof]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_locallyLindelof
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[submaximal](../properties/submaximal.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Every Lindelöf neighbourhood has
[countable extent](lindelof-implies-countable-extent.md)
and is [submaximal](subspace-submaximal.md), so is
[σ-discrete](countable-extent-submaximal-imply-sigma-discrete.md).
Apply the [local criterion](submaximal-local-sigma-discreteness.md).
$\blacksquare$
