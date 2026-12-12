---
name: σ-relatively compact spaces are Markov Menger
kind: implication
hypotheses: [sigma-relatively-compact]
conclusion: markov-menger
status: lean
lean: TopologyByExample.CoverGames.markov_of_sigmaRelative
---
## Statement

σ-relatively compact spaces are Markov Menger.

## Proof

Fix a sequence of relatively compact sets $A_n$ covering the space.
At turn $n$ select finitely many members of the current cover covering $A_n$. $\blacksquare$
