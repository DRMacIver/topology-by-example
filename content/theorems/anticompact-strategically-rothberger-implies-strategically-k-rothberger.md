---
name: Anticompact strategically Rothberger spaces are strategically $k$-Rothberger
kind: implication
hypotheses: [anticompact, strategically-rothberger]
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicK_of_anticompact
cross_ids:
  pi-base: [T000379]
---
## Statement

Every [anticompact](../properties/anticompact.md)
[strategically Rothberger](../properties/strategically-rothberger.md) space
is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

The [single-selection tuple construction](strategically-rothberger-implies-omega-rothberger.md)
chooses one member from each successive $\omega$-cover using only the history
through the current move, and the choices form an $\omega$-cover. Since
compact subsets here are exactly the finite subsets, the $k$-covers
coincide with the $\omega$-covers. This gives the required strategy.
$\blacksquare$
