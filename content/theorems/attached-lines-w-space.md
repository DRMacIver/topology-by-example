---
name: The W-space property for spaces with attached lines
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.w-space, arg1.discrete]
  - [~arg1.discrete, result.w-space]
status: lean
lean: TopologyByExample.AttachedLines.wSpace_iff_discrete
lean_proof: >-
  ⟨fun ht hw ↦ by have := ht; exact TopologyByExample.AttachedLines.wSpace_iff_discrete.mp hw,
   fun hd ↦ by have := hd; exact TopologyByExample.AttachedLines.wSpace_iff_discrete.mpr hd⟩
---
## Statement

For a [$T_1$](../properties/t1.md) space $X$, its space with
[attached lines](../operators/attached-lines.md) is a
[$W$-space](../properties/w-space.md) exactly when $X$ is discrete.

## Proof

Every $W$-space is [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md),
which [forces discreteness](attached-lines-frechet.md) of $X$.
Conversely, a disjoint sum of lines is first countable and hence
[a $W$-space](first-countable-implies-w-space.md). $\blacksquare$
