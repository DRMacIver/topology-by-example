---
name: Metrizable
aliases: []
cross_ids:
  steen-seebach: metrizable
  pi-base: P000053
  mathlib: TopologicalSpace.MetrizableSpace
lean: TopologicalSpace.MetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.metrizableSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 37", note: "definition"}
forms:
  adjective: metrizable
  predicate: is metrizable
  negation: is not metrizable
  plural: are metrizable
  plural_negation: are not metrizable
---
## Definition

A space $(X, \tau)$ is **metrizable** if there is a metric $d$ on $X$ whose
open balls $B(x, r) = \{y : d(x, y) < r\}$ form a base for $\tau$.

## Motivation

Metrizability is one of the central properties of general topology, identifying those spaces whose topology can be described by a distance function and thus analysed with sequences, Cauchy completeness, and quantitative estimates. Every metrizable space is [paracompact](paracompact.md), [perfectly normal](perfectly-normal.md), and [first-countable](first-countable.md), and metrization theorems—such as Urysohn's theorem for [regular](regular.md) [second-countable](second-countable.md) spaces and the Nagata–Smirnov theorem via a [$\sigma$-locally finite base](sigma-locally-finite-base.md)—characterise metrizability purely in topological terms. It sits between [completely metrizable](completely-metrizable.md) and [pseudometrizable](pseudometrizable.md) spaces.

## Conventions

- A space is *pseudometrizable* if its topology is induced in the same way by a
  pseudometric, in which distinct points may have distance $0$.
