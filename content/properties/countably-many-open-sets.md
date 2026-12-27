---
name: "Countably many open sets"
aliases: ["countable topology"]
role: secondary
counted: false
lean: TopologyByExample.CountablyManyOpenSets X
lean_invariant: TopologyByExample.CountablyManyOpenSets.invariant
forms:
  noun: "countably many open sets"
  predicate: "has countably many open sets"
  negation: "does not have countably many open sets"
  plural: "have countably many open sets"
  plural_negation: "do not have countably many open sets"
---
## Definition

A space $X$ has **countably many open sets** if its topology is at
most countable. Equivalently, it has at most countably many closed sets,
by taking complements.

## Motivation

A countable topology is a [countable base](../theorems/countable-opens-implies-second-countable.md).
A countable topology [rules out an infinite discrete subspace](../theorems/countable-opens-implies-no-infinite-discrete-subspace.md)
because every subset of a discrete subspace occurs as a trace of an open set.
