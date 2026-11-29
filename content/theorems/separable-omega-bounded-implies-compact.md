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

A countable dense set has closure the whole space, and this closure is compact.
$\blacksquare$
