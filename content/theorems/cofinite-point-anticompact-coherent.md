---
name: Adjoining a cofinite point to an anticompact space gives a coherent space
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.anticompact, result.coherent]
status: lean
lean: TopologyByExample.CofinitePoint.coherent_of_anticompact
lean_proof: "fun h ↦ @TopologyByExample.CofinitePoint.coherent_of_anticompact X _ h"
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of an
[anticompact](../properties/anticompact.md) space is
[coherent](../properties/coherent.md).

## Proof

Every compact subset of the original space is finite, so all its
subsets are compact. Apply the sufficient direction of the
[compact-subset criterion](cofinite-point-compact-subsets.md).
$\blacksquare$
