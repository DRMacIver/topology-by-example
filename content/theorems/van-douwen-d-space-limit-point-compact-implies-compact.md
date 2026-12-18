---
name: Limit point compact D-spaces are compact
kind: implication
hypotheses: [van-douwen-d-space, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.VanDouwenDSpace.compact_of_limitPointCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[D-space](../properties/van-douwen-d-space.md) is [compact](../properties/compact.md).

## Proof

Given an open cover, assign to each point a member containing it.
The D-space property gives a closed discrete set whose assigned members
cover the space. A closed discrete set has no accumulation point, so
limit point compactness makes this set finite. Its assigned members give
a finite subcover. $\blacksquare$
