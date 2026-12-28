---
name: Countable neighbourhoods with a countable base
kind: implication
hypotheses: [locally-countable, first-countable]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[first countable](../properties/first-countable.md) space is
[locally second countable](../properties/locally-second-countable.md).

## Proof

Take a countable neighbourhood of a given point. It is first countable
as a subspace. The union of countable local bases of open sets at its
points is a countable base for the neighbourhood. $\blacksquare$
