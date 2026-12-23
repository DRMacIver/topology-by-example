---
name: Door
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000126
lean: TopologyByExample.DoorSpace X
lean_invariant: TopologyByExample.DoorSpace.invariant
forms:
  adjective: door
  predicate: is a door space
  negation: is not a door space
  plural: are door spaces
  plural_negation: are not door spaces
---
## Definition

A **door space** is a space in which every subset is open or closed, possibly both.

## Motivation

In a door space every set is open or closed, whereas in a [discrete](../theorems/discrete-implies-door.md) space every set is both. The condition is restrictive: a door space that is not [almost discrete](almost-discrete.md) is [anticompact](../theorems/door-not-anticompact-implies-almost-discrete.md), and a [connected door space is biconnected](../theorems/connected-door-implies-biconnected.md). The [Sierpiński space](../spaces/sierpinski-space/index.md) is the smallest door space that is not discrete.
