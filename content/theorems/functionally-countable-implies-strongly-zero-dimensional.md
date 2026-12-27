---
name: A countable real image allows a clopen cut
kind: implication
hypotheses: [functionally-countable]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.FunctionallyCountable.stronglyZeroDimensional
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) space is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Every continuous real function takes only countably many values on
the nonisolated points in particular. Apply the
[level cut argument](countable-nonisolated-image-implies-strongly-zero-dimensional.md). $\blacksquare$
