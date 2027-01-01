---
name: Quasi-Polish
aliases: []
role: secondary
counted: false
lean: (TopologyByExample.QuasiPolishSpace X)
lean_invariant: TopologyByExample.QuasiPolishSpace.invariant
forms:
  adjective: quasi-Polish
  predicate: is quasi-Polish
  negation: is not quasi-Polish
  plural: are quasi-Polish
  plural_negation: are not quasi-Polish
references:
  - {source: de-brecht-quasi-polish, locator: "Definition 16", note: "definition"}
---
## Definition

A space is **quasi-Polish** if it is [second countable](second-countable.md)
and [completely quasi-metrizable](completely-quasi-metrizable.md).

## Motivation

Every [Polish space](../theorems/polish-implies-quasi-polish.md) is
quasi-Polish. Within the quasi-Polish spaces,
[regularity](../theorems/quasi-polish-regular-implies-polish.md)
recovers precisely the Polish spaces. The wider class includes all
[second countable locally compact sober spaces](../theorems/second-countable-locally-compact-sober-implies-quasi-polish.md).
