---
name: Anticompact $\omega$-Lindelöf spaces are $k$-Lindelöf
kind: implication
hypotheses: [anticompact, omega-lindelof]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.CoverGames.kLindelof_of_anticompact
cross_ids:
  pi-base: [T000377]
---
## Statement

Every [anticompact](../properties/anticompact.md)
[$\omega$-Lindelöf](../properties/omega-lindelof.md) space is
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

The compact subsets are precisely the finite subsets, so the $k$-covers
are precisely the $\omega$-covers. $\blacksquare$
