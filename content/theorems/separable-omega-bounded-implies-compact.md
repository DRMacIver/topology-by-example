---
name: Separable ω-bounded spaces are compact
kind: implication
hypotheses: [separable, omega-bounded]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded
---
## Statement

Every separable [ω-bounded](../properties/omega-bounded.md) space is compact.

## Proof

Let $D$ be a countable dense subset of the space. Its closure is the whole space,
and is compact since the space is ω-bounded. $\blacksquare$
