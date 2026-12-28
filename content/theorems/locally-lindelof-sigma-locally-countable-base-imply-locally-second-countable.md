---
name: Counting basic open sets in Lindelöf neighbourhoods
kind: implication
hypotheses: [locally-lindelof, sigma-locally-countable-base]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.locallySecondCountable_of_locallyLindelof
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

At each point take a Lindelöf neighbourhood. Intersecting the basic
open sets with this neighbourhood gives a σ-locally countable base
in the subspace. Since the neighbourhood is weakly Lindelöf, it is
[second countable](sigma-locally-countable-base-weakly-lindelof-imply-second-countable.md).
$\blacksquare$
