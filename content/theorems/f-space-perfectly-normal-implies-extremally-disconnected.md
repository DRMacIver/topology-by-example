---
name: 'Open sets in perfectly normal F-spaces'
kind: implication
hypotheses: [f-space, perfectly-normal]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.extremal_of_perfect_f
cross_ids:
  pi-base: [T000694]
---
## Statement

Every perfectly normal F-space is extremally disconnected.

## Proof

For each open $U$, both $U$ and $X\setminus\overline U$ are cozero
sets by perfect normality. Since they are disjoint, their closures are
disjoint by the F-space property. Thus $X\setminus\overline U$ is closed,
as required. $\blacksquare$
