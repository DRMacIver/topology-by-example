---
name: 'Submaximality in the co-countable extension'
kind: transfer
operator: cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~result.submaximal, arg2.discrete]
  - [~arg1.discrete, ~arg2.discrete, result.submaximal]
status: lean
lean: TopologyByExample.CocountableExtension.submaximal_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CocountableExtension.submaximal_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.submaximal_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.submaximal_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X,N$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ is [submaximal](../properties/submaximal.md)
if and only if both $X$ and $N$ are [discrete](../properties/discrete.md).

## Proof

A submaximal extension is [nodec](submaximal-implies-nodec.md)
and [$T_{1/2}$](submaximal-implies-t-half.md). By the
[nodec criterion](cocountable-extension-nodec.md), $X$ is discrete and $N$ has a
partition topology. Moreover [$N$ is $T_{1/2}$](cocountable-extension-t-half.md).
Thus every singleton in $N$ is open, since closed sets are open there.

Conversely, if both spaces are discrete, every point outside $X$ is
isolated. The complement of any dense set lies in the closed discrete
subspace $X$, so it is closed. $\blacksquare$
