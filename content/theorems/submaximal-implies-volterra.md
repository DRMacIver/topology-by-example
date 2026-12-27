---
name: 'Every submaximal space is Volterra'
kind: implication
hypotheses: [submaximal]
conclusion: volterra
status: lean
lean: TopologyByExample.VolterraSpace.of_submaximal
---
## Statement

Every [submaximal space](../properties/submaximal.md) is
[Volterra](../properties/volterra.md).

## Proof

Any two dense sets are open. Intersecting the first with a nonempty
open set gives a nonempty open set, which meets the second. In particular
the intersection of two dense $G_\delta$ sets is dense. $\blacksquare$
