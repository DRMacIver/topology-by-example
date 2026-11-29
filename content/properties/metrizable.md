---
name: Metrizable
aliases: []
cross_ids:
  steen-seebach: metrizable
  pi-base: P000053
  mathlib: TopologicalSpace.MetrizableSpace
lean: TopologicalSpace.MetrizableSpace X
references:
  - {source: steen-seebach-2e, locator: "p. 37", note: "definition"}
  - {source: steen-seebach-2e, locator: "p. 38", note: "metrizable uniformities"}
---
## Definition

A space $(X, \tau)$ is **metrizable** if there is a metric $d$ on $X$ whose
open balls $B(x, r) = \{y : d(x, y) < r\}$ form a base for $\tau$.

## Conventions

- The weaker notion of a *pseudometrizable* space drops the requirement that
  distinct points have positive distance.
- A metrizable *uniformity* is a different notion, not this property.
