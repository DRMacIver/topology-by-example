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

Completeness belongs to a metric, but having some complete compatible metric is a property of the topology. It is what the Baire category theorem uses: every [completely metrizable space is a Baire space](../theorems/completely-metrizable-implies-baire.md). Adding [separability](separable.md) gives the [Polish](../theorems/conditions-imply-polish.md) spaces. The [rationals](../spaces/rationals/index.md) are metrizable but not completely metrizable. For metrizable spaces the property agrees with being [strongly Choquet](../theorems/metrizable-strongly-choquet-implies-completely-metrizable.md), which is defined without a metric.

## Conventions

- Some authors call this property *topologically complete*. Others use that
  phrase for Tychonoff spaces that are $G_\delta$ sets in their Stone–Čech
  compactification.
