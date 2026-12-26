---
name: "Countably many clopen sets"
aliases: ["countable clopen algebra"]
role: secondary
counted: false
lean: TopologyByExample.CountablyManyClopenSets X
lean_invariant: TopologyByExample.CountablyManyClopenSets.invariant
forms:
  noun: "countably many clopen sets"
  predicate: "has countably many clopen sets"
  negation: "does not have countably many clopen sets"
  plural: "have countably many clopen sets"
  plural_negation: "do not have countably many clopen sets"
---
## Definition

A space has **countably many clopen sets** if at most countably
many of its subsets are both open and closed.

## Motivation

Clopen sets correspond to continuous maps into a two-point discrete
space, by taking characteristic functions. In a [zero-dimensional](zero-dimensional.md)
space they form a base, so a countable clopen algebra
[implies second countability](../theorems/countable-clopens-zero-dimensional-imply-second-countable.md).
