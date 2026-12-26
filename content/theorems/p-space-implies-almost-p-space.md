---
name: 'Every P-space is an almost P-space'
kind: implication
hypotheses: [p-space]
conclusion: almost-p-space
status: lean
lean: TopologyByExample.AlmostPSpace.of_pSpace
---
## Statement

Every [P-space](../properties/p-space.md) is an
[almost P-space](../properties/almost-p-space.md).

## Proof

Every $G_\delta$ set in a P-space is open, so any nonempty one
is its own nonempty interior. $\blacksquare$
