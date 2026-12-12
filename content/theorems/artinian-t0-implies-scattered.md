---
name: Every Artinian T₀ space is scattered
kind: implication
hypotheses:
- artinian
- t0
conclusion: scattered
status: lean
lean: TopologyByExample.ArtinianSpace.scattered
cross_ids:
  pi-base:
  - T000831
---
## Statement

Every Artinian T₀ space is scattered.

## Proof

Given a nonempty set $S$, choose a minimal open set $U$ meeting $S$. Any open set meeting $U\cap S$ must contain $U$, since its intersection with $U$ still meets $S$. Thus the points of $U\cap S$ have identical open neighbourhoods. By T₀ there is only one such point, isolated in $S$. $\blacksquare$
