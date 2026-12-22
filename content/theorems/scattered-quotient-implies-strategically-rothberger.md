---
name: A Rothberger strategy from a scattered Kolmogorov quotient
kind: general
concerns:
  properties: [countably-metacompact, lindelof, scattered, strategically-rothberger]
status: lean
lean: TopologyByExample.CoverGames.strategicallyRothberger_of_scattered_quotient
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[Lindelöf](../properties/lindelof.md) space with
[scattered](../properties/scattered.md)
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Every nonempty closed set has a nonempty
[relatively open part](scattered-kolmogorov-quotient.md) whose points
have the same open neighbourhoods. One member of any open cover
suffices to cover this part, since a member containing any point of
the part contains all of it. The
[covering strategy theorem](cover-strategies-from-relative-pieces.md)
gives the result. $\blacksquare$
