---
name: Spectral
aliases: []
role: secondary
cross_ids:
  pi-base: P000075
lean: SpectralSpace X
lean_invariant: TopologyByExample.Spectral.invariant
forms:
  adjective: spectral
  predicate: is spectral
  negation: is not spectral
  plural: are spectral
  plural_negation: are not spectral
---
## Definition

A **spectral** space is a [compact](compact.md) [sober](sober.md) space in which the [compact open sets form a basis](compact-open-basis.md) and the intersection of any two compact open sets is compact.

## Motivation

Spectral spaces are the spaces that arise as prime spectra of commutative rings with the Zariski topology. They are [compact](../theorems/spectral-implies-compact.md), [sober](../theorems/spectral-implies-sober.md) and [coherent](../theorems/spectral-implies-coherent.md), and have a [base of compact open sets](../theorems/spectral-implies-compact-open-basis.md). They generalise [Stone spaces](../theorems/stone-space-implies-spectral.md), and a Hausdorff spectral space is a Stone space. The [Sierpiński space](../spaces/sierpinski-space/index.md) is a spectral space that is not T₁.
