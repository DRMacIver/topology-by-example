---
name: "The duplicate of a $T_1$ almost P-space"
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~arg1.almost-p-space, result.almost-p-space]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.almostP_of_t1
lean_proof: "fun h ↦ @TopologyByExample.AlexandroffDuplicate.almostP_of_t1 _ _ h"
---
## Statement

If $X$ is a [$T_1$](../properties/t1.md)
[almost P-space](../properties/almost-p-space.md), then
its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
is an almost P-space.

## Proof

A $G_\delta$ singleton in $X$ has nonempty interior, so
is open. Apply the [singleton criterion](alexandroff-duplicate-almost-p-singletons.md). $\blacksquare$
