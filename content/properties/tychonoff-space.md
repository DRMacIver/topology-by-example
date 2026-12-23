---
name: Tychonoff
aliases: []
role: secondary
cross_ids:
  pi-base: P000006
lean: CompletelyRegularSpace X ∧ T2Space X
lean_invariant: TopologyByExample.PropertyCombinations.Tychonoff.invariant
forms:
  adjective: Tychonoff
  predicate: is Tychonoff
  negation: is not Tychonoff
  plural: are Tychonoff
  plural_negation: are not Tychonoff
---
## Definition

A space $X$ is **Tychonoff** if it is [completely regular](completely-regular.md) and [Hausdorff](t2.md).

## Motivation

Tychonoff spaces are precisely the spaces that embed as subspaces of
[compact](compact.md) [Hausdorff](t2.md) spaces, and equivalently the spaces
that admit a Stone–Čech compactification. Because their topology is completely
determined by continuous real-valued functions, they form the standard setting
for much of functional analysis and general topology, sitting between
[regular](regular.md) Hausdorff and [normal](normal.md) Hausdorff spaces.
