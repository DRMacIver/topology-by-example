---
name: A space with a focal point is Markov Rothberger
kind: implication
hypotheses: [has-focal-point]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.HasFocalPoint.markovRothberger
---
## Statement

A space with a [focal point](../properties/has-focal-point.md) is
[Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Fix a focal point $p$. From each open cover choose a member containing $p$.
This member must be the whole space, so the second player wins by making
this choice at each turn. The choice depends only on the current cover.
$\blacksquare$
