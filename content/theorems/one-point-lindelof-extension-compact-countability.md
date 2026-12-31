---
name: Countable compact subsets in a one-point Lindelöf extension
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.metrizable, ~arg1.compact-sets-countable, result.compact-sets-countable]
status: lean
lean: TopologyByExample.LindelofExtension.compact_countable
lean_proof: fun _ ↦ TopologyByExample.LindelofExtension.compact_countable
---
## Statement

Suppose $X$ is [metrizable](../properties/metrizable.md) and
[all its compact subsets are countable](../properties/compact-sets-countable.md).
Then all compact subsets of its
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
are countable.

## Proof

A compact subset has [compact trace on $X$](one-point-lindelof-extension-compact-trace.md).
It consists of this countable trace and at most one further point.
$\blacksquare$
