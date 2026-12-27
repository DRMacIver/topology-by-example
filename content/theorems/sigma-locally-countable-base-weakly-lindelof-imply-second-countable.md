---
name: 'Counting basic open sets on a dense union'
kind: implication
hypotheses: [sigma-locally-countable-base, weakly-lindelof]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.secondCountable
---
## Statement

A [weakly Lindelöf space](../properties/weakly-lindelof.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [second countable](../properties/second-countable.md).

## Proof

The weak Lindelöf degree is countable. The
[weight bound](sigma-locally-countable-base-weight-bound.md) gives
a countable base. $\blacksquare$
