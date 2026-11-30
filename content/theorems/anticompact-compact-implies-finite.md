---
name: Anticompact compact spaces are finite
kind: implication
hypotheses: [anticompact, compact]
conclusion: finite
status: lean
lean: TopologyByExample.AnticompactSpace.finite
cross_ids:
  pi-base: [T000303]
---
## Statement

Every [anticompact](../properties/anticompact.md) [compact](../properties/compact.md)
space is [finite](../properties/finite.md).

## Proof

If $X$ is compact, the subset $X$ is compact, so it is finite when $X$ is
anticompact. $\blacksquare$
