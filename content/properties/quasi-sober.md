---
name: Quasi-sober
role: secondary
cross_ids:
  pi-base: P000192
lean: QuasiSober X
lean_invariant: TopologyByExample.Homeomorph.quasiSober_iff
forms:
  adjective: quasi-sober
  predicate: is quasi-sober
  negation: is not quasi-sober
  plural: are quasi-sober
  plural_negation: are not quasi-sober
---
## Definition

A space $X$ is **quasi-sober** if every nonempty irreducible closed subset
$F$ is the closure of a singleton $\{p\}$. The point $p$ is a *generic point*
of $F$. A closed set is *irreducible* if it cannot be written as the union
of two proper closed subsets.

## Motivation

In a quasi-sober space every nonempty irreducible closed set is the closure of a point. This is [sobriety](../theorems/sober-implies-quasi-sober.md) without the uniqueness of the point, so a [T₀ quasi-sober space is sober](../theorems/quasi-sober-t0-implies-sober.md). It holds in every [R₁](../theorems/r1-implies-quasi-sober.md) space, in particular in every Hausdorff or regular one. An [indiscrete pair of points](../spaces/indiscrete-pair/index.md) is quasi-sober but not sober, and the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is not quasi-sober.
