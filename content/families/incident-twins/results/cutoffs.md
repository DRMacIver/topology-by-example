---
name: 'The graph criterion for continuous Urysohn separation'
order: 9
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.strong_iff
---
## Statement

For selective $K$, the space $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md)
if and only if the graph [admits cutoffs](thinning.md).

## Proof

*From cutoffs to separation.* Cutoffs give
[locally constant clopen choices](sufficiency.md).

*From separation to cutoffs.* The [gap estimate](necessity.md)
uses selectivity of $K$ to leave only countably many neighbours
at each code before the final increase of thresholds. $\blacksquare$
