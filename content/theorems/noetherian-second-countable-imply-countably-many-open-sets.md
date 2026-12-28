---
name: 'Counting the open sets of a second countable Noetherian space'
kind: implication
hypotheses: [noetherian, second-countable]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.countablyManyOpenSets_of_noetherian
---
## Statement

A [second countable](../properties/second-countable.md)
[Noetherian](../properties/noetherian.md) space has only
[countably many open sets](../properties/countably-many-open-sets.md).

## Proof

Fix a countable base. Each open set is compact, so finitely many of
the basic open sets contained in it suffice to cover it. There are
only countably many such finite unions. $\blacksquare$
