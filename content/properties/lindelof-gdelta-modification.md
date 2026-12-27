---
name: 'Lindelöf $G_\delta$ modification'
aliases: [Lindelöf P-modification]
role: secondary
counted: false
lean: (TopologyByExample.LindelofGDeltaModification X)
lean_invariant: TopologyByExample.LindelofGDeltaModification.invariant
forms:
  noun: 'a Lindelöf $G_\delta$ modification'
  predicate: 'has a Lindelöf $G_\delta$ modification'
  negation: 'does not have a Lindelöf $G_\delta$ modification'
  plural: 'have Lindelöf $G_\delta$ modifications'
  plural_negation: 'do not have Lindelöf $G_\delta$ modifications'
---
## Definition

A space $X$ has a **Lindelöf $G_\delta$ modification** if its
[$G_\delta$ modification](../operators/gdelta-modification.md)
is [Lindelöf](lindelof.md).

## Motivation

Equivalently [every cover by $G_\delta$ sets has a countable subcover](../theorems/lindelof-gdelta-modification-covers.md).
This follows from a [winning strategy in the Rothberger game](../theorems/strategically-rothberger-implies-lindelof-gdelta-modification.md)
and implies both the [Alster property](../theorems/lindelof-gdelta-modification-implies-alster.md)
and the [Gerlits–Nagy γ property](../theorems/lindelof-gdelta-modification-implies-gamma-space.md).
For a space with [$G_\delta$ points](gdelta-points.md) it amounts to
[countability](../theorems/lindelof-gdelta-modification-gdelta-points-implies-countable.md).
