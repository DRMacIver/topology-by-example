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

Equivalently, $X$ is [T₀](t0.md) and every nonempty irreducible closed subset of $X$ has at least one generic point: uniqueness of generic points for all singletons $\overline{\{x\}}$ is equivalent to distinct points having distinct closures, which is T₀, and conversely in a T₀ space any two generic points of the same closed set have identical closures and must coincide.
