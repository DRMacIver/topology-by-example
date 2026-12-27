---
name: σ-relative compactness gives powerful Lindelöfness
kind: implication
hypotheses: [sigma-relatively-compact]
conclusion: powerfully-lindelof
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.powerful
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md) space is [powerfully Lindelöf](../properties/powerfully-lindelof.md).

## Proof

Apply the [countable product theorem](sigma-relatively-compact-countable-products.md)
with all factors equal. $\blacksquare$
