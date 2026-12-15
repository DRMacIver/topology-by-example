---
name: 'Every D-space of countable extent is Lindelöf'
kind: implication
hypotheses: [countable-extent, van-douwen-d-space]
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k5_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k5_1 _ _ h1 h2)"
---
## Statement

Every D-space of countable extent is Lindelöf.

## Proof

Given an open cover, assign to each point a cover member containing it. The [D-space
property](../properties/van-douwen-d-space.md) supplies a closed discrete set whose assigned members
cover the space. This set is countable by [countable extent](../properties/countable-extent.md). $\blacksquare$
