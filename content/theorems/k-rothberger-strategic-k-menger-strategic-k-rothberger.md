---
name: Single choices in the $k$-cover game on $k$-Rothberger spaces
kind: implication
hypotheses: [k-rothberger, strategically-k-menger]
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicKRothberger_of_kRothberger
---
## Statement

Every [$k$-Rothberger](../properties/k-rothberger.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

Apply the [single selection theorem](strategic-single-targets.md)
with compact sets as the targets. The $k$-Rothberger property supplies
the selection principle and the strategic $k$-Menger property supplies
the winning strategy with finite choices. $\blacksquare$
