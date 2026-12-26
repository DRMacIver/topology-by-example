---
name: Functional countability passes from a nonempty product to both factors
kind: transfer
operator: product
clauses:
  - [~result.functionally-countable, arg1.functionally-countable]
  - [~result.functionally-countable, arg2.functionally-countable]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.FunctionallyCountable.of_prod h).1,
  fun h ↦ (TopologyByExample.FunctionallyCountable.of_prod h).2⟩
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.FunctionallyCountable.of_prod
---
## Statement

If $X\times Y$ is nonempty and [functionally countable](../properties/functionally-countable.md), then both $X$ and $Y$ are functionally countable.

## Proof

Both projections are continuous surjections, so use the
[continuous image theorem](functionally-countable-continuous-images.md). $\blacksquare$
