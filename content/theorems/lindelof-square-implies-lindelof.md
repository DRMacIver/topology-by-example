---
name: Lindelöfness descends from a square
kind: implication
hypotheses: [lindelof-square]
conclusion: lindelof
status: lean
lean: TopologyByExample.LindelofSquare.lindelof
---
## Statement

A space with a [Lindelöf square](../properties/lindelof-square.md) is [Lindelöf](../properties/lindelof.md).

## Proof

The first projection is a continuous surjection. Lindelöfness passes
to continuous images by pulling open covers back. $\blacksquare$
