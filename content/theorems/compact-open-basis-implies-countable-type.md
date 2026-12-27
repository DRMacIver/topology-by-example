---
name: A compact open basis gives countable type
kind: implication
hypotheses: [compact-open-basis]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_prespectral
---
## Statement

Every space with a [compact open basis](../properties/compact-open-basis.md)
is [of countable type](../properties/countable-type.md).

## Proof

The basic compact open sets form a cover, so the
[compact open cover theorem](compact-open-cover-countable-type.md) applies. $\blacksquare$
