---
name: Spaces with finitely many open sets are Markov Rothberger
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.FiniteOpens.markov
---
## Statement

A space with [finitely many open sets](../properties/finitely-many-open-sets.md)
is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

For a nonempty space choose a point from each class of topologically
indistinguishable points. Only finitely many classes occur. At turn $n$ choose
a member of the given cover containing the $n$th representative, cycling through
the list. Fix the choice for each cover and turn in advance. Each chosen member
covers the whole class of that representative. In the empty space any selections
suffice. $\blacksquare$
