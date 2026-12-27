---
name: 'Finiteness of discrete open families'
order: 9
status: lean
lean: TopologyByExample.EscapingTraces.Data.discrete_finite
---
## Statement

Every discrete indexed family of nonempty open sets in $Y$ is finite.

## Proof

Each point has a neighbourhood meeting at most one member,
so apply [finiteness for locally finite families](finite.md). $\blacksquare$
