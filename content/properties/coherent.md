---
name: Coherent
aliases: []
lean: TopologyByExample.CoherentSpace X
lean_invariant: TopologyByExample.Homeomorph.coherentSpace_iff
forms:
  adjective: coherent
  predicate: is coherent
  negation: is not coherent
  plural: are coherent
  plural_negation: are not coherent
---
## Definition

A subset of a topological space $X$ is *saturated* if it equals the intersection of all open subsets of $X$ containing it. A space $X$ is **coherent** if the intersection of any two compact saturated subsets of $X$ is compact.

## Motivation

In a coherent space the intersection of two compact saturated sets is compact. This holds in every [Hausdorff](t2.md) space, where compact sets are closed, and more generally in every [KC](../theorems/kc-implies-coherent.md) space and every [R₁](../theorems/r1-implies-coherent.md) space. In non-Hausdorff spaces it is a genuine restriction, and it is one of the conditions satisfied by [spectral](../theorems/spectral-implies-coherent.md) spaces, alongside [compactness](compact.md), [sobriety](sober.md) and a [base of compact open sets](compact-open-basis.md).

## Conventions

Some authors in algebraic geometry use "coherent space" as a synonym for a spectral space, requiring compactness, sobriety, a basis of compact open sets, and coherence together.
