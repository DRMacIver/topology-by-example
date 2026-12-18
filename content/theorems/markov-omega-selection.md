---
name: Markov selections from $\omega$-covers
kind: general
concerns: {properties: [sigma-relatively-compact, omega-menger]}
status: lean
lean: TopologyByExample.CoverGames.markovOmega_of_sigmaRelative
---
## Statement

On a [$\sigma$-relatively compact space](../properties/sigma-relatively-compact.md)
one can make the finite selections for the
[$\omega$-Menger property](../properties/omega-menger.md) using only the
current cover and the inning number.

## Proof

Fix a countable cover by relatively compact sets and schedule all pairs
$(A,n)$ consisting of a finite union of these sets and a natural number.
Use the [finite power argument](sigma-relatively-compact-implies-omega-menger.md)
at the assigned inning to choose finitely many members of the current
cover such that each subset of $A$ of size at most $n$ lies in one of them.
Fix a choice for every pair and possible current cover in advance.
Each finite subset of the space is captured at its assigned turn.
$\blacksquare$
