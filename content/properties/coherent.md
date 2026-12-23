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

In a [Hausdorff](t2.md) space every subset is saturated and every compact subset is closed, so coherence holds automatically. In non-Hausdorff settings such as domain theory and algebraic geometry, coherence is a key finiteness condition: together with compactness, [sobriety](sober.md), and a basis of compact open sets, it characterises [spectral](spectral.md) spaces.

## Conventions

Some authors in algebraic geometry use "coherent space" as a synonym for a spectral space, requiring compactness, sobriety, a basis of compact open sets, and coherence together.
