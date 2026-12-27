---
name: "A Markov strategy for a countable topology"
kind: implication
hypotheses: [countably-many-open-sets]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.CountablyManyOpenSets.markovRothberger
---
## Statement

Every space with [countably many open sets](../properties/countably-many-open-sets.md)
is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Partition the space into classes of points having exactly the same
open neighbourhoods. Distinct classes have distinct closures of their
representative singletons. There are only countably many closed sets,
so there are at most countably many classes.

If the space is nonempty, enumerate its classes, repeating them if
necessary. In inning $n$ select, by a fixed choice rule, a member of
the current cover containing a representative of the $n$th class.
It contains every point of that class. Every class is reached, and this
strategy uses only the current cover and the inning number. On the
empty space any legal selection wins. $\blacksquare$
