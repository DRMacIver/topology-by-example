---
name: A countable base of regular open sets
kind: implication
hypotheses: [semiregular, countably-many-regular-open-sets]
conclusion: second-countable
status: lean
lean: TopologyByExample.Cardinals.secondCountable_of_countablyManyRegularOpenSets
---
## Statement

A [semiregular](../properties/semiregular.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [second countable](../properties/second-countable.md).

## Proof

The regular open sets form a base by semiregularity, and this base
is countable by hypothesis. $\blacksquare$
