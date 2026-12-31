---
name: Failure of compact coherence in one-point Lindelöf extensions
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.metrizable, ~arg1.compact-sets-countable, ~result.k1-space, arg1.countable]
status: lean
lean: TopologyByExample.LindelofExtension.not_coherent
lean_proof: >-
  fun _ hc hk ↦ Classical.byContradiction fun hu ↦
    TopologyByExample.LindelofExtension.not_coherent hu hc hk
---
## Statement

Suppose $X$ is [uncountable](../properties/countable.md) and
[metrizable](../properties/metrizable.md), and
[all its compact subsets are countable](../properties/compact-sets-countable.md).
Then the [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is not [compactly coherent](../properties/k1-space.md).

## Proof

As $X$ is uncountable, each neighbourhood of the new point meets it. So $X$ is not closed in
$L(X)$. Yet for every compact $K$ in the extension,
[$K\cap X$ is compact in $X$](one-point-lindelof-extension-compact-trace.md).
It is therefore closed in the [KC extension](one-point-lindelof-extension-kc.md)
and in particular in $K$. $\blacksquare$
