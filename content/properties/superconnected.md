---
name: "Superconnected"
role: secondary
counted: false
lean: TopologyByExample.SuperconnectedSpace X
lean_invariant: TopologyByExample.SuperconnectedSpace.invariant
references:
  - {source: banakh-stelmakh-coregular, locator: "Abstract"}
forms:
  adjective: "superconnected"
  predicate: "is superconnected"
  negation: "is not superconnected"
  plural: "are superconnected"
  plural_negation: "are not superconnected"
---
## Definition

A space is **superconnected** if for every $n\geq 1$ and any nonempty
open sets $U_1,\ldots,U_n$,
$$\bigcap_{i=1}^n\overline{U_i}\ne\varnothing.$$

## Motivation

An [anti-Urysohn space](anti-urysohn.md) has the intersection property
for two sets. Requiring it for every finite family makes it possible
to choose a single point whose every neighbourhood meets each of a
prescribed finite list of nonempty open sets.
