---
name: The one-point Lindelöf extension of a metrizable space is KC exactly when compact subsets of the space are countable
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.metrizable, ~result.kc-space, arg1.compact-sets-countable]
  - [~arg1.metrizable, ~arg1.compact-sets-countable, result.kc-space]
status: lean
lean: TopologyByExample.LindelofExtension.kc_iff
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LindelofExtension.kc_iff.mp,
   fun _ ↦ TopologyByExample.LindelofExtension.kc_iff.mpr⟩
---
## Statement

For a [metrizable](../properties/metrizable.md) space $X$, the
[one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [KC](../properties/kc-space.md) if and only if
[every compact subset of $X$ is countable](../properties/compact-sets-countable.md).

## Proof

A compact subset of $X$ stays compact in $L(X)$. If it is closed
there, its complement is an open neighbourhood of the new point,
so the subset is countable.

Conversely, let $K$ be compact in $L(X)$. Its
[trace on $X$ is compact](one-point-lindelof-extension-compact-trace.md),
hence closed in $X$ and, by hypothesis, countable. Thus $K$ itself
is countable and its complement has open trace, as required.
$\blacksquare$
