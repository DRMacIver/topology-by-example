---
name: Menger spaces are Lindelöf
kind: implication
hypotheses: [menger]
conclusion: lindelof
status: lean
lean: TopologyByExample.CoverGames.menger_lindelof
---
## Statement

Menger spaces are Lindelöf.

## Proof

Repeat a given nonempty open cover at every turn. The union of the selected finite subfamilies is a countable subcover. An empty cover is already countable. $\blacksquare$
