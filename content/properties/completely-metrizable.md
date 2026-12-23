---
name: Completely metrizable
aliases: [topologically complete]
cross_ids:
  steen-seebach: topologically-complete
  pi-base: P000055
  mathlib: TopologicalSpace.IsCompletelyMetrizableSpace
lean: TopologicalSpace.IsCompletelyMetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 37", note: "calls this property \"topologically complete\""}
  - {source: willard, locator: "24.2", note: "definition"}
  - {source: willard, locator: "24F", note: "uses \"topologically complete\" for a different property"}
  - {source: engelking, locator: "Section 4.3, p. 268", note: "definition"}
  - {source: encyclopedia-general-topology, locator: "Article e-5, p. 251", note: "definition"}
forms:
  adjective: completely metrizable
  predicate: is completely metrizable
  negation: is not completely metrizable
  plural: are completely metrizable
  plural_negation: are not completely metrizable
---
## Definition

A space $(X, \tau)$ is **completely metrizable** if there is a complete metric
$d$ on $X$ whose open balls form a base for $\tau$. In particular every
completely metrizable space is [metrizable](metrizable.md).

## Motivation

Complete metrizability is a topological invariant—unlike completeness of a fixed metric—and captures the spaces to which the Baire category theorem applies in the metric setting, so every completely metrizable space is a [Baire](baire.md) space. Together with [separability](separable.md) it defines [Polish](polish.md) spaces, the standard setting of descriptive set theory, and among metrizable spaces it coincides with [Čech completeness](cech-complete.md).

## Conventions

- Some authors call this property *topologically complete*. Others use that
  phrase for Tychonoff spaces that are $G_\delta$ sets in their Stone–Čech
  compactification.
