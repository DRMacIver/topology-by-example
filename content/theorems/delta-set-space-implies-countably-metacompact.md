---
name: "$\\Delta$-spaces are countably metacompact"
kind: implication
hypotheses: [delta-set-space]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.DeltaSetSpace.countablyMetacompact
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Apply the [open expansion criterion](decreasing-closed-set-expansions-imply-countably-metacompact.md)
to the special case of decreasing sequences of closed sets. $\blacksquare$
