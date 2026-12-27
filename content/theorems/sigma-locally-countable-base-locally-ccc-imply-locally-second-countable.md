---
name: 'Counting locally countable families on ccc neighbourhoods'
kind: implication
hypotheses: [sigma-locally-countable-base, locally-ccc]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.locallySecondCountable
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Choose a neighbourhood satisfying the countable chain condition.
This makes it [weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
The traces of the original base give a σ-locally countable base
there. Now use the
[weakly Lindelöf criterion](sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md). $\blacksquare$
