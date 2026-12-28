---
name: Nodec spaces with a locally countable base are strongly zero-dimensional
kind: implication
hypotheses: [locally-countable-base, nodec]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.HasLocallyCountableBase.stronglyZeroDimensional_of_nodec
---
## Statement

Every [nodec space](../properties/nodec.md) with a
[locally countable base](../properties/locally-countable-base.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Every second countable open subspace is
[nodec](subspace-nodec.md) and has a countable network,
so it is a [Lindelöf Σ-space](countable-network-implies-lindelof-sigma.md).
Consequently it is
[strategically Rothberger](nodec-lindelof-sigma-imply-strategically-rothberger.md)
and hence [functionally countable](strategically-rothberger-implies-functionally-countable.md).
Apply the [clopen cut criterion](locally-countable-base-clopen-cuts.md). $\blacksquare$
