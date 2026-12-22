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

Spectral spaces are precisely the topological spaces that arise as the prime spectrum $\operatorname{Spec}(R)$ of a commutative ring with the Zariski topology, by Hochster's characterisation theorem. Through Priestley duality they also correspond to bounded distributive lattices, generalising the Stone duality between [Stone spaces](stone-space.md) and Boolean algebras to the non-Hausdorff setting. Every Stone space is spectral, and spectral spaces provide a rich source of [compact](compact.md) [sober](sober.md) spaces that need not be T₁.
