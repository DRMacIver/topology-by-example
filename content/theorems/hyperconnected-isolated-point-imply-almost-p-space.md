---
name: 'Hyperconnected spaces with an isolated point are almost P-spaces'
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: almost-p-space
status: lean
lean: TopologyByExample.AlmostPSpace.of_hyperconnected
---
## Statement

A [hyperconnected space](../properties/hyperconnected.md) with
an [isolated point](../properties/has-isolated-point.md) is an
[almost P-space](../properties/almost-p-space.md).

## Proof

Each nonempty open set must meet the open singleton at the isolated
point. Thus every nonempty intersection of open sets contains that
singleton and has nonempty interior. $\blacksquare$
