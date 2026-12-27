---
name: "Anti-Urysohn"
role: secondary
counted: false
lean: TopologyByExample.AntiUrysohnSpace X
lean_invariant: TopologyByExample.AntiUrysohnSpace.invariant
references:
  - {source: juhasz-soukup-szentmiklossy-anti-urysohn, locator: "Abstract"}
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

## Motivation

Testing closures in place of open sets weakens
[hyperconnectedness](hyperconnected.md). Disjoint nonempty open sets
are allowed, as in the [Hausdorff space of finite
orientations](../spaces/finite-orientations/index.md).
The condition prevents a continuous map to a [Urysohn space](urysohn.md)
from taking two different values.
