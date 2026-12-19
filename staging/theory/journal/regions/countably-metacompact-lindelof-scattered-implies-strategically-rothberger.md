---
name: Countably metacompact Lindelöf scattered spaces are strategically Rothberger
kind: implication
hypotheses: [countably-metacompact, lindelof, scattered]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicallyRothberger_of_scattered
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[Lindelöf](../properties/lindelof.md) [scattered](../properties/scattered.md)
space is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Every nonempty closed set has a relatively open singleton.
Thus the [Kolmogorov quotient is scattered](scattered-kolmogorov-quotient.md),
which gives a [winning strategy](scattered-quotient-implies-strategically-rothberger.md).
$\blacksquare$
