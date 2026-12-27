---
name: "Finite neighbourhoods give local second countability"
kind: implication
hypotheses: [locally-finite]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_locallyFinite
---
## Statement

Every [locally finite](../properties/locally-finite.md) space is
[locally second countable](../properties/locally-second-countable.md).

## Proof

The open subsets of a finite neighbourhood form a finite base
for its subspace topology. $\blacksquare$
