---
name: 'Submaximality in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~result.submaximal, arg2.discrete]
  - [~arg1.discrete, ~arg2.discrete, result.submaximal]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.submaximal_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.submaximal_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.submaximal_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.submaximal_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [submaximal](../properties/submaximal.md)
if and only if both $X$ and $N$ are [discrete](../properties/discrete.md).

## Proof

A submaximal extension is [nodec](submaximal-implies-nodec.md)
and [$T_{1/2}$](submaximal-implies-t-half.md). By the
[nodec criterion](private-cocountable-extension-nodec.md), $X$ is discrete and $N$ has a
partition topology. Moreover [$N$ is $T_{1/2}$](private-cocountable-extension-t-half.md).
Thus every singleton in $N$ is open, since closed sets are open there.

Conversely, if both spaces are discrete, every point outside $X$ is
isolated. The complement of any dense set lies in the closed discrete
subspace $X$, so it is closed. $\blacksquare$
