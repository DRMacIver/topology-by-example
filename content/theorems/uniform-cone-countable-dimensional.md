---
name: Countable dimension of a uniform-height cone
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.countable-dimensional, result.countable-dimensional]
  - [~result.countable-dimensional, arg1.countable-dimensional]
status: lean
lean: TopologyByExample.UniformCone.countableDimensional_base
lean_proof: >-
  ⟨fun h ↦ by
    let := h
    exact TopologyByExample.OpenProblems.Solutions.Sweep30F1Toolkit.uniformCone_countableDimensional,
  fun h ↦ by
    let := h
    exact TopologyByExample.UniformCone.countableDimensional_base⟩
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on $X$ is
[countable-dimensional](../properties/countable-dimensional.md) if and
only if $X$ is countable-dimensional.

## Proof

Suppose $X$ is countable-dimensional. The positive part of the cone
is $X\times(0,1]$. Both factors are countable unions of zero-dimensional
spaces, so their product is covered by countably many products of
zero-dimensional spaces. Each such product is zero-dimensional. Add the
singleton apex to this cover. Conversely, intersect a countable cover of
the cone by zero-dimensional subspaces with the copy of $X$ at height one.
$\blacksquare$
