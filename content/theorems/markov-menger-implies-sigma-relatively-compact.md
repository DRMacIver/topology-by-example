---
name: Markov Menger spaces are σ-relatively compact
kind: implication
hypotheses: [markov-menger]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaRelative_of_markov
---
## Statement

Markov Menger spaces are σ-relatively compact.

## Proof

Fix a winning Markov strategy and let $A_n$ consist of the points covered
at turn $n$ for every possible choice of the current cover. Thus every
open cover admits a finite subfamily covering $A_n$. If a point belonged
to none of the $A_n$, the first player could choose at each turn a cover
whose response misses that point. The strategy would lose. $\blacksquare$
