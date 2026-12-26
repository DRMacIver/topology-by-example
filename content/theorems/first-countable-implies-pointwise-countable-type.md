---
name: First countable spaces are of pointwise countable type
kind: implication
hypotheses: [first-countable]
conclusion: pointwise-countable-type
status: lean
lean: TopologyByExample.pointwiseCountableType_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md) space is
[of pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

At each point a countable local base of open sets is a countable
outer base for the singleton, which is compact. $\blacksquare$
