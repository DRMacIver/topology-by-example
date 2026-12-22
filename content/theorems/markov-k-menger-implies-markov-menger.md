---
name: Markov $k$-Menger spaces are Markov Menger
kind: implication
hypotheses: [markov-k-menger]
conclusion: markov-menger
status: lean
lean: TopologyByExample.CoverGames.markovMenger_of_markovK
cross_ids:
  pi-base: [T000727]
---
## Statement

Every [Markov $k$-Menger](../properties/markov-k-menger.md) space is
[Markov Menger](../properties/markov-menger.md).

## Proof

Whenever the current open cover admits a finite subcover, play one and
win immediately. Otherwise its finite unions form a $k$-cover by compactness.
Feed that cover to the Markov $k$-Menger strategy at the current inning,
and play the finitely many constituents of its chosen unions. If no turn
wins immediately, the unions selected form a $k$-cover, hence cover all
singletons. Fixing the auxiliary choices in advance gives a Markov strategy. $\blacksquare$
