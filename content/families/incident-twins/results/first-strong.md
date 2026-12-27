---
name: 'First countability gives continuous Urysohn separation'
order: 20
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.first_strong
---
## Statement

If $K$ is selective and $X$ is first countable, then $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md).

## Proof

The active anchors are [closed in $K$](active.md) and discrete
there, hence [countable](../../isolated-twin-deletions/values/countable-extent.md).
At inactive codes choose thresholds excluding all incident edges.
With initial threshold zero elsewhere, each remaining edge has
both endpoints among just countably many codes. Use
[threshold raising](thinning.md) and the [cutoff criterion](cutoffs.md). $\blacksquare$
