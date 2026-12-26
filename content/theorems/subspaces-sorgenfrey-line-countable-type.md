---
name: 'Every subspace of the Sorgenfrey line has countable type'
kind: general
concerns:
  properties: [countable-type]
status: lean
lean: TopologyByExample.SorgenfreyLine.countableType_of_embedding
---
## Statement

Every subspace of the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md)
has [countable type](../properties/countable-type.md).

## Proof

The [countable local bases](../spaces/sorgenfrey-line/first-countable.md) restrict to
countable local bases in the subspace. Its compact sets are compact in the line,
so they are [countable](../spaces/sorgenfrey-line/results/compact-subsets-countable.md).
They therefore have [countable character](first-countable-countable-compact-character.md)
in the subspace. $\blacksquare$
