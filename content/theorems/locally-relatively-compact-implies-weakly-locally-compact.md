---
name: Locally relatively compact spaces are weakly locally compact
kind: implication
hypotheses: [locally-relatively-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.LocallyRelativelyCompactSpace.weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000007]
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Let $x$ be a point of a locally relatively compact space $X$, and choose an open
set $U \ni x$ with $\overline{U}$ compact. Then $\overline{U}$ is a compact set
containing the open set $U$, which contains $x$, so it is a compact
neighbourhood of $x$. $\blacksquare$
