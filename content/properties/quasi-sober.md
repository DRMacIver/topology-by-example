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

Quasi-sobriety is the non-[T₀](t0.md) version of [sobriety](sober.md): it requires every nonempty irreducible closed set to have a generic point, without requiring that point to be unique. Adding [T₀](t0.md) recovers sobriety, and every [Hausdorff](t2.md) space is quasi-sober because its only nonempty irreducible closed subsets are singletons. The property is natural in algebraic geometry and domain theory when working with spaces that may have topologically indistinguishable points.
