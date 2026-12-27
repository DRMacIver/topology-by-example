---
name: "Anti-Urysohn"
role: secondary
counted: false
lean: TopologyByExample.AntiUrysohnSpace X
lean_invariant: TopologyByExample.AntiUrysohnSpace.invariant
references:
  - {source: juhasz-soukup-szentmiklossy-anti-urysohn, locator: "Abstract", note: "definition, for infinite Hausdorff spaces"}
forms:
  adjective: "anti-Urysohn"
  predicate: "is anti-Urysohn"
  negation: "is not anti-Urysohn"
  plural: "are anti-Urysohn"
  plural_negation: "are not anti-Urysohn"
---
## Definition

A space is **anti-Urysohn** if
$\overline U\cap\overline V\ne\varnothing$ whenever $U,V$ are nonempty
open sets. Equivalently, any two nonempty regular closed sets meet.

## Conventions

Many authors reserve the term for infinite Hausdorff spaces. Neither
condition is assumed here.

## Motivation

Testing closures in place of open sets weakens
[hyperconnectedness](hyperconnected.md). Disjoint nonempty open sets
are allowed, as in the [Hausdorff space of finite
orientations](../spaces/finite-orientations/index.md).
The condition prevents a continuous map to a [Urysohn space](urysohn.md)
from taking two different values, as a
[Urysohn anti-Urysohn space has at most one point](../theorems/anti-urysohn-urysohn-imply-subsingleton.md).
