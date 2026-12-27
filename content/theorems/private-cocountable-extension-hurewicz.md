---
name: The Hurewicz property on private co-countable extensions
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.hurewicz, arg1.hurewicz]
  - [~result.hurewicz, arg2.hurewicz]
  - [~arg1.hurewicz, ~arg2.hurewicz, result.hurewicz]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.hurewicz_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mp (TopologyByExample.PrivateCocountableExtension.hurewicz_iff.mp h)).1,
  fun h ↦ (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mp (TopologyByExample.PrivateCocountableExtension.hurewicz_iff.mp h)).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.hurewicz_iff.mpr (TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff.mpr ⟨h, k⟩)⟩
---
## Statement

Let $X$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has [the Hurewicz property](../properties/hurewicz.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
Equivalently, both $X$ and $N$ must be Hurewicz.

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](hurewicz-inducing-closed-range.md).

Conversely, if the sum has the property, so does
[the extension with free copies](cocountable-extension-hurewicz.md).
Removing the free copies, an open union, leaves a closed copy of $P(X,N)$.
Apply the same closed subspace theorem.

The equivalence with the two individual conditions is the [sum theorem](sum-hurewicz.md). $\blacksquare$
