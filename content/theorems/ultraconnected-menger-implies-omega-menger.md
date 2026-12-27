---
name: Ultraconnected Menger spaces are ω-Menger
kind: implication
hypotheses: [ultraconnected, menger]
conclusion: omega-menger
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaWins_of_ultraconnected
lean_proof: TopologyByExample.SelectionPrinciples.omegaWins_of_ultraconnected h1 h2
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[Menger](../properties/menger.md) space is [ω-Menger](../properties/omega-menger.md).

## Proof

Given a sequence of $\omega$-covers, choose finitely many members of each
so that the chosen sets cover the space. Each finite set has a
[common specialization](ultraconnected-lindelof-implies-omega-lindelof.md).
Any chosen set containing that point contains the entire finite set.
The chosen sets are proper because the given covers are $\omega$-covers. $\blacksquare$
