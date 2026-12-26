---
name: Sober
aliases: []
role: secondary
cross_ids:
  pi-base: P000073
lean: TopologyByExample.SoberSpace X
lean_invariant: TopologyByExample.Homeomorph.soberSpace_iff
forms:
  adjective: sober
  predicate: is sober
  negation: is not sober
  plural: are sober
  plural_negation: are not sober
---
## Definition

A nonempty closed subset $F$ of a topological space $X$ is *[irreducible](../glossary/irreducible-closed-set.md)* if it cannot be written as the union of two proper closed subsets of $F$. A point $x \in F$ is a *[generic point](../glossary/irreducible-closed-set.md)* of $F$ if $F = \overline{\{x\}}$.

A space $X$ is **sober** if every nonempty irreducible closed subset of $X$ has a unique generic point.

Equivalently, $X$ is [T₀](t0.md) and every nonempty irreducible closed subset
of $X$ has a generic point. The closure of a singleton $\{x\}$ is irreducible,
since any closed set containing $x$ contains the whole closure. Thus uniqueness
of generic points forces distinct points to have distinct closures, which is
the T₀ condition. Conversely, two generic points of the same closed set have
the same closure, so in a T₀ space they coincide.

## Motivation

In a sober space every irreducible closed set is the closure of exactly one point, so the points can be recovered from the lattice of open sets. The property lies between the [Hausdorff](../theorems/t2-implies-sober.md) and [T₀](../theorems/sober-implies-t0.md) axioms. It is unrelated to [T₁](t1.md): the [Sierpiński space](../spaces/sierpinski-space/index.md) is sober but not T₁, and the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is T₁ but not sober. Without the T₀ axiom one speaks of [quasi-sober](../theorems/sober-implies-quasi-sober.md) spaces.
