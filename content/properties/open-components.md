---
name: Open components
role: secondary
cross_ids:
  pi-base: P000234
lean: TopologyByExample.LocalHomotopy.OpenComponents (X)
lean_invariant: TopologyByExample.LocalHomotopy.OpenComponents.congr
definition_note:
  note: Each connected neighbourhood lies in the component of its centre.
  lean: [TopologyByExample.LocalHomotopy.components_iff]
forms:
  noun: open components
  predicate: has open components
  negation: does not have open components
  plural: have open components
  plural_negation: do not have open components
---
## Definition

A space has **open components** if each of its components is open.
Equivalently, each point has a [connected](connected.md) neighbourhood.
Indeed, any such neighbourhood lies in the component of the point,
and conversely an open component is itself such a neighbourhood.

## Motivation

When its components are open, a space is the disjoint sum of its components, and questions about it often reduce to the [connected](../theorems/connected-implies-open-components.md) case. This holds in every [locally connected](../theorems/locally-connected-implies-open-components.md) space, but is weaker: the [topologist's sine curve](../spaces/topologists-sine-curve/index.md) is connected, so its only component is open, but it is not locally connected. The [rationals](../spaces/rationals/index.md) do not have open components, because their components are single points.
