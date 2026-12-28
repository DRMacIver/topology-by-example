---
name: Semi-Hausdorff anti-Urysohn spaces have no cut points
kind: implication
hypotheses: [anti-urysohn, semi-hausdorff]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.AntiUrysohnSpace.not_hasCutPoint
---
## Statement

No [semi-Hausdorff](../properties/semi-hausdorff.md)
[anti-Urysohn](../properties/anti-urysohn.md) space has a
[cut point](../properties/has-cut-point.md).

## Proof

Deleting a [finite set](anti-urysohn-semi-hausdorff-finite-deletions.md)
leaves a connected space. In particular, deleting any one point leaves
a connected space. $\blacksquare$
