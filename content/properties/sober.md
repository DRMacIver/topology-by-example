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

## Motivation

Sobriety is the separation axiom that bridges general topology and pointless topology (locale theory): sober spaces are precisely those that can be recovered up to homeomorphism from their lattice of open sets. It sits strictly between [T₀](t0.md) and [Hausdorff](t2.md), and is independent of [T₁](t1.md)—an infinite cofinite space is T₁ without being sober, whereas the Sierpiński space and prime spectra of commutative rings are sober without being T₁. Every sober space is [quasi-sober](quasi-sober.md), and sobriety is a key ingredient in the definition of [spectral](spectral.md) spaces.
