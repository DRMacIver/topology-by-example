---
name: Countably infinite spaces are infinite
kind: implication
hypotheses: [countably-infinite]
conclusion: ~finite
status: lean
lean: TopologyByExample.not_finite_of_cardinalityAleph0
cross_ids:
  pi-base: [T000455]
---
## Statement

No [countably infinite](../properties/countably-infinite.md) space is
[finite](../properties/finite.md).

## Proof

The image of a finite set under any map to $\mathbb{N}$ is bounded, so no such
map is surjective. $\blacksquare$
