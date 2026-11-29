---
name: Metrizable
aliases: []
cross_ids:
  steen-seebach: metrizable
  pi-base: P000053
  mathlib: TopologicalSpace.MetrizableSpace
lean: TopologicalSpace.MetrizableSpace X
---
## Definition

A space $(X, \tau)$ is **metrizable** if there is a metric $d$ on $X$ whose
open balls $B(x, r) = \{y : d(x, y) < r\}$ form a base for $\tau$.

## Conventions

- Mathlib's `TopologicalSpace.MetrizableSpace` asks for a metric space
  structure inducing the topology (via a countably generated uniformity plus
  T₀ in its implementation); this is the same notion. The weaker
  `PseudoMetrizableSpace` drops the requirement that distinct points have
  positive distance.
- *Counterexamples in Topology* and π-Base use the same definition. The book
  also speaks of metrizable *uniformities*; that is not this property.
