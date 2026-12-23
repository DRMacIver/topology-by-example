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

Metrizability means that the topology comes from a distance, which makes sequences and quantitative estimates available. Every metrizable space is [paracompact](../theorems/metrizable-implies-paracompact.md), [perfectly normal](../theorems/metrizable-implies-perfectly-normal.md) and [first countable](../theorems/metrizable-implies-first-countable.md). There are characterisations in purely topological terms. For example, a [second countable](second-countable.md) regular Hausdorff space is metrizable, and so is every regular Hausdorff space with a [σ-locally finite base](sigma-locally-finite-base.md).

## Conventions

- A space is *pseudometrizable* if its topology is induced in the same way by a
  pseudometric, in which distinct points may have distance $0$.
