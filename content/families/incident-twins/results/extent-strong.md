---
name: 'Countable extent gives continuous Urysohn separation'
order: 21
status: lean
lean: TopologyByExample.IncidentTwins.Graph.countable_strong
---
## Statement

If $X$ has countable extent, then $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md).

## Proof

Each level of vertices is [closed](bounded.md) and discrete,
so there are only countably many edges altogether. Start all
thresholds at zero and use [threshold raising](thinning.md).
The resulting cutoffs [suffice](sufficiency.md). $\blacksquare$
