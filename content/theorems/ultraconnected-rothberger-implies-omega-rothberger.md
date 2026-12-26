---
name: Ultraconnected Rothberger spaces are ω-Rothberger
kind: implication
hypotheses: [ultraconnected, rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaWins_of_ultraconnected
lean_proof: TopologyByExample.SelectionPrinciples.omegaWins_of_ultraconnected h1 h2
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[Rothberger](../properties/rothberger.md) space is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Given a sequence of $\omega$-covers, choose one member of each
so that the chosen sets cover the space. Each finite set has a
[common specialization](ultraconnected-lindelof-implies-omega-lindelof.md).
Any chosen set containing that point contains the entire finite set.
The chosen sets are proper because the given covers are $\omega$-covers. $\blacksquare$
