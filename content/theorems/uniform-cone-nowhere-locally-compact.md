---
name: Nowhere local compactness of a uniform-height cone
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.nowhere-locally-compact, arg1.subsingleton, result.nowhere-locally-compact]
  - [~result.nowhere-locally-compact, arg1.nowhere-locally-compact]
status: lean
lean: TopologyByExample.UniformCone.nowhereLocallyCompactSpace
lean_proof: >-
  ⟨fun k ↦ or_iff_not_imp_left.mpr (fun h ↦ by
    have := not_subsingleton_iff_nontrivial.mp h
    let := k
    exact TopologyByExample.UniformCone.nowhereLocallyCompactSpace),
  fun k ↦ by
    let := k
    exact TopologyByExample.UniformCone.nowhereLocallyCompactSpace_of⟩
---
## Statement

For $X$ with at least two points, the [uniform-height cone](../operators/uniform-cone.md)
on $X$ is [nowhere locally compact](../properties/nowhere-locally-compact.md)
if and only if $X$ is nowhere locally compact.

## Proof

Suppose a compact subset of the cone has nonempty interior. Every nonempty
open set meets a positive height, since even a neighbourhood of the apex
contains points on every spine. Intersect the compact set with a horizontal
slice through such an interior point. This slice is a closed copy of $X$,
so $X$ has a compact subset with nonempty interior.

Conversely, if $K$ is compact with nonempty interior in $X$, then
$K\times[1/2,1]$ is compact with nonempty interior in the open part of
positive height and hence in the cone. $\blacksquare$
