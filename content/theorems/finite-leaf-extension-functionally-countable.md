---
name: Functional countability and the private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.functionally-countable, arg1.functionally-countable]
  - [~result.functionally-countable, result.countable-extent]
  - [~arg1.functionally-countable, ~result.countable-extent, result.functionally-countable]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.FiniteLeafExtension.functionallyCountable_iff.mp h).1,
  fun h ↦ (TopologyByExample.FiniteLeafExtension.functionallyCountable_iff.mp h).2,
  fun h k ↦ TopologyByExample.FiniteLeafExtension.functionallyCountable_iff.mpr ⟨h, k⟩⟩
status: lean
lean: TopologyByExample.FiniteLeafExtension.functionallyCountable_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $E$ of $X$
is [functionally countable](../properties/functionally-countable.md) if and only if $X$ is functionally countable and $E$ has
[countable extent](../properties/countable-extent.md).

When $X$ is [$T_1$](../properties/t1.md), [countable extent](finite-leaf-extension-countable-extent.md)
can equivalently be required of $X$.

## Proof

Take the projection $p$ onto $X$ with the original copy as continuous section.
All other points are isolated, and $x\mapsto d(x,0)$ is a second
section through closed isolated points.

If $E$ is functionally countable, so is its
[continuous image](functionally-countable-continuous-images.md) $X$.
The [two sections](functionally-countable-retract-countable-extent.md)
give countable extent of $E$. Conversely, the
[retraction criterion](functionally-countable-retract-isolated-complement.md)
lifts functional countability to $E$ when $E$ has countable extent. $\blacksquare$
