---
name: Almost P-spaces with a locally countable base are strongly zero-dimensional
kind: implication
hypotheses: [locally-countable-base, almost-p-space]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.HasLocallyCountableBase.stronglyZeroDimensional_of_almostP
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) with a
[locally countable base](../properties/locally-countable-base.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Every second countable open subspace is an
[almost P-space](open-subspace-almost-p-space.md) satisfying the
countable chain condition, so it is
[functionally countable](almost-p-space-ccc-imply-functionally-countable.md).
Apply the [clopen cut criterion](locally-countable-base-clopen-cuts.md). $\blacksquare$
