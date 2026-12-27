---
name: 'ω-bounded spaces are compact-bounded'
kind: implication
hypotheses: [omega-bounded]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_omegaBounded
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) space is
[compact-bounded](../properties/compact-bounded.md).

## Proof

Choose a point in each given nonempty open set. The closure of the countable
set of choices is compact and meets all the open sets. $\blacksquare$
