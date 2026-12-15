---
name: Anticompact $\sigma$-relatively compact spaces are Markov $k$-Menger
kind: implication
hypotheses: [anticompact, sigma-relatively-compact]
conclusion: markov-k-menger
status: lean
lean: TopologyByExample.CoverGames.markovK_of_anticompact_relative
---
## Statement

Every [anticompact](../properties/anticompact.md)
[$\sigma$-relatively compact](../properties/sigma-relatively-compact.md)
space is [Markov $k$-Menger](../properties/markov-k-menger.md).

## Proof

On an anticompact space the compact subsets are precisely the finite
ones. The legal covers and the winning condition are therefore the
same as in the [Markov game for $\omega$-covers](markov-omega-selection.md).
$\blacksquare$
