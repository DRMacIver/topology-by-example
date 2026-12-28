---
name: Compact and finite targets in anticompact spaces
kind: implication
hypotheses: [anticompact, omega-lindelof]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.CoverGames.countableSubcover_compact_of_anticompact
lean_proof: '@TopologyByExample.CoverGames.countableSubcover_compact_of_anticompact X _ h1 h2'
---
## Statement

Every [anticompact](../properties/anticompact.md)
[$\omega$-Lindelöf](../properties/omega-lindelof.md) space is
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

In an anticompact space the compact sets are exactly the finite sets.
Thus the $k$-covers are exactly the $\omega$-covers, and the same is
true of the desired countable subcovers. $\blacksquare$
