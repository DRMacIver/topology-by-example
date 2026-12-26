---
name: 'Resolvability of the one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.resolvable, arg1.resolvable]
  - [~result.resolvable, ~arg1.compact]
  - [~arg1.resolvable, arg1.compact, result.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.onePoint_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.ResolvableSpace.onePoint_iff.mp h).1,
  fun h ↦ (TopologyByExample.ResolvableSpace.onePoint_iff.mp h).2,
  fun h ↦ or_iff_not_imp_left.mpr fun hn ↦
  TopologyByExample.ResolvableSpace.onePoint_iff.mpr ⟨h, hn⟩⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [resolvable](../properties/resolvable.md) if and only if $X$ is
resolvable and [noncompact](../properties/compact.md).

## Proof

Two disjoint dense subsets restrict to disjoint dense sets in the open
subspace $X$. If $X$ is compact, the new point is isolated, making this
impossible in $X^*$. If $X$ is noncompact, $X$ is dense in $X^*$, so
any two disjoint dense sets in $X$ are dense in $X^*$ as well. $\blacksquare$
