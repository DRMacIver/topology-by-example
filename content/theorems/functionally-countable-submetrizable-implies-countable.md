---
name: A submetrizable functionally countable space is countable
kind: implication
hypotheses: [functionally-countable, submetrizable]
conclusion: countable
status: lean
lean: TopologyByExample.FunctionallyCountable.countable_of_submetrizable
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) [submetrizable](../properties/submetrizable.md) space is
[countable](../properties/countable.md).

## Proof

Apply the [image theorem](functionally-countable-metrizable-images.md) to the identity map. $\blacksquare$
