---
name: 'Stars are first countable and continuously Urysohn'
order: 25
when: [star]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.of_star
---
## Statement

When the graph is a star, $X$ is first countable and
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md).

## Proof

Away from the centre there is only one incident edge at each
code. Thus only the two centre anchors can be active, a closed
set in $K$. Apply the [first countability criterion](active.md).
For [cutoffs](thinning.md) use zero at the centre and one more
than the level of the unique edge at every other code. These
[suffice for separation](sufficiency.md). $\blacksquare$
