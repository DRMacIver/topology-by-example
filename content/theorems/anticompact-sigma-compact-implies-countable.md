---
name: Anticompact σ-compact spaces are countable
kind: implication
hypotheses: [anticompact, sigma-compact]
conclusion: countable
status: lean
lean: TopologyByExample.AnticompactSpace.countable
cross_ids:
  pi-base: [T000304]
---
## Statement

Every [anticompact](../properties/anticompact.md)
[σ-compact](../properties/sigma-compact.md) space is
[countable](../properties/countable.md).

## Proof

A σ-compact space $X$ is the union of countably many compact sets $K_n$. If $X$ is
anticompact, each $K_n$ is finite, so $X$ is a countable union of finite sets, and
is countable. $\blacksquare$
