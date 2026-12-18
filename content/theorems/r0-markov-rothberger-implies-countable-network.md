---
name: Markov Rothberger R₀ spaces have a countable network
kind: implication
hypotheses: [r0, markov-rothberger]
conclusion: countable-network
status: lean
lean: TopologyByExample.DispersionTargets.network_of_markov
---
## Statement

Every [Markov Rothberger](../properties/markov-rothberger.md)
[R₀](../properties/r0.md) space has a
[countable network](../properties/countable-network.md).

## Proof

Fix a winning strategy. For each turn let $A_n$ consist of the points
covered by the move on that turn regardless of the current cover.
These sets cover the space, since if a point lies outside their union
one can choose a cover on each turn causing the strategy to miss it.

Each $A_n$ lies in a single class of topologically indistinguishable
points if it is nonempty. Indeed, in an R₀ space two distinguishable
points have disjoint singleton closures. The complements of those
closures form an open cover, so the strategy cannot cover both points
on that turn. Every open set containing a point of $A_n$ therefore
contains all of $A_n$. Thus these sets form a network. $\blacksquare$
